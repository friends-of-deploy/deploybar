import Foundation

/// Vercel keeps its historical name; it's now an alias of the shared error type
/// so both `VercelClient` and `GitHubClient` throw one thing the aggregator handles.
typealias VercelClientError = ProviderClientError

struct VercelClient: Sendable {
    typealias Fetch = @Sendable (URLRequest) async throws -> (Data, URLResponse)

    private static let decoder = JSONDecoder()

    let credentials: VercelCredentials
    /// The scope's project list between polls; nil lists every time.
    let projectCache: VercelProjectCache?
    let fetch: Fetch

    init(credentials: VercelCredentials,
         projectCache: VercelProjectCache? = nil,
         fetch: @escaping Fetch = { try await URLSession.shared.data(for: $0) }) {
        self.credentials = credentials
        self.projectCache = projectCache
        self.fetch = fetch
    }

    func deployments(limit: Int = 100) async throws -> [Deployment] {
        let data = try await get(path: "/v6/deployments", query: [URLQueryItem(name: "limit", value: String(limit))])
        let deployments = try Self.decoder.decode(DeploymentsResponse.self, from: data).deployments
        await projectCache?.note(deploymentsOf: Set(deployments.map(\.name)), cacheKey)
        return deployments
    }

    /// Per token too: two logins may not see the same projects in one team.
    private var cacheKey: String { "\(credentials.token.hashValue)/\(credentials.teamId ?? "")" }

    /// All projects in the scope. `/v9/projects` pages at 100; we follow the
    /// `pagination.next` cursor until it's nil so teams with >100 projects aren't
    /// silently truncated. Capped at 50 pages (5000 projects) as a runaway guard.
    func projects() async throws -> [Project] {
        if let cached = await projectCache?.projects(cacheKey) { return cached }
        let all = try await listProjects()
        await projectCache?.store(all, cacheKey)
        return all
    }

    private func listProjects() async throws -> [Project] {
        var all: [Project] = []
        var until: Double?
        for _ in 0..<50 {
            var query = [URLQueryItem(name: "limit", value: "100")]
            if let until { query.append(URLQueryItem(name: "until", value: String(Int(until)))) }
            let data = try await get(path: "/v9/projects", query: query)
            let page = try Self.decoder.decode(ProjectsResponse.self, from: data)
            all.append(contentsOf: page.projects)
            guard let next = page.pagination?.next else { break }
            until = next
        }
        return all
    }

    /// The build log lines for a deployment, oldest first. Used to extract the
    /// failure output of an errored deployment for copying to the clipboard.
    func buildEvents(deploymentId: String) async throws -> [BuildEvent] {
        // `builds=1` includes build-step output; the response is a JSON array of events.
        let data = try await get(path: "/v3/deployments/\(deploymentId)/events",
                                 query: [URLQueryItem(name: "builds", value: "1")])
        return try Self.decoder.decode([BuildEvent].self, from: data)
    }

    private func get(path: String, query: [URLQueryItem]) async throws -> Data {
        var comps = URLComponents(string: "https://api.vercel.com\(path)")!
        var items = query
        if let team = credentials.teamId { items.append(URLQueryItem(name: "teamId", value: team)) }
        comps.queryItems = items
        var req = URLRequest(url: comps.url!)
        req.setValue("Bearer \(credentials.token)", forHTTPHeaderField: "Authorization")

        let (data, response) = try await fetch(req)
        guard let http = response as? HTTPURLResponse else { throw VercelClientError.http(-1) }
        // Before the auth check: a throttled 403 is not a credential problem.
        if http.isRateLimited { throw VercelClientError.rateLimited(retryAfter: http.retryAfterSeconds) }
        if http.statusCode == 401 || http.statusCode == 403 { throw VercelClientError.unauthorized }
        guard (200..<300).contains(http.statusCode) else { throw VercelClientError.http(http.statusCode) }
        return data
    }
}

/// Each scope's project list between polls. `/v9/projects` embeds every
/// project's latest deployments, so on a busy team almost every poll changes
/// its ETag and re-downloads the whole list — about 900 KB of JSON for 100
/// projects — although DeployBar reads nothing from it that the deployments
/// list doesn't carry fresher. Reloaded after `ttl`, or on the next poll once a
/// deployment names a project the list lacks.
actor VercelProjectCache {
    static let shared = VercelProjectCache()
    static let ttl: TimeInterval = 10 * 60

    private struct List {
        let projects: [Project]
        let listedAt: Date
        /// Deployment names this listing was checked against and lacks — a
        /// deleted project's deployments linger, and must not reload every poll.
        let unmatched: Set<String>
    }
    private var lists: [String: List] = [:]
    private var deploymentNames: [String: Set<String>] = [:]
    private let now: () -> Date

    init(now: @escaping () -> Date = Date.init) { self.now = now }

    func projects(_ key: String) -> [Project]? {
        guard let list = lists[key], now().timeIntervalSince(list.listedAt) < Self.ttl else { return nil }
        return list.projects
    }

    func store(_ projects: [Project], _ key: String) {
        let unmatched = deploymentNames[key, default: []].subtracting(projects.map(\.name))
        lists[key] = List(projects: projects, listedAt: now(), unmatched: unmatched)
    }

    /// Drops a list that lacks a project these deployments belong to (matched by
    /// name, as `DeploymentStore` does), so a new project arrives next poll.
    func note(deploymentsOf names: Set<String>, _ key: String) {
        deploymentNames[key] = names
        guard let list = lists[key] else { return }
        if !names.subtracting(list.projects.map(\.name)).subtracting(list.unmatched).isEmpty { lists[key] = nil }
    }
}
