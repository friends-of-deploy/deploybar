# Changelog

Release notes for DeployBar. Earlier releases are available on
[GitHub Releases](https://github.com/friends-of-deploy/deploybar/releases).

## [1.4.0] - 2026-12-01

DeployBar 1.4 lets you remove CLI logins and refresh an account on demand,
stops notifications about runs that finished long ago, and polls with a
fraction of the network traffic.

### Accounts

- Vercel CLI and GitHub CLI accounts can now be removed with "−" in Settings.
  Your CLI stays signed in, and the account doesn't come back on the next
  launch.
- Removed CLI logins are listed under "+", with a Restore button to bring
  them back.
- A new "Refresh now" button in an account's Information tab reloads its
  organizations and deployments right away. A renamed Vercel team or GitHub
  organization used to keep its old name until DeployBar restarted.

### Notifications

- No more "done" notifications about old runs. When GitHub or Azure DevOps
  briefly failed to return a repository's runs, DeployBar forgot them and
  announced them again once they came back, even weeks after anything ran.
- Notifications now say "Pipeline done", "Pipeline failed", "Pipeline started"
  and "Pipeline canceled", since a run isn't always a deployment. The toggles
  in Settings use the same names.
- A finished run's badge says "Done" instead of "Ready".

### Lighter polling

- Avatars and project icons load once and stay put. They no longer flash back
  to a placeholder each time the list refreshes.
- DeployBar downloads about a third of what it used to while polling. Vercel's
  project list is reloaded every 10 minutes instead of on every poll, and
  Azure DevOps polls fetch only new and still-running pipeline runs, cutting
  that account's traffic by about 90%.

[Full changes since 1.3.0](https://github.com/friends-of-deploy/deploybar/compare/v1.3.0...v1.4.0)

## [1.3.1-beta.2] - 2026-11-27

DeployBar 1.3.1 beta 2 lets you remove CLI logins and refresh an account on
demand.

### Accounts

- Vercel CLI and GitHub CLI accounts can now be removed with "−" in Settings.
  Your CLI stays signed in, and the account doesn't come back on the next
  launch.
- Removed CLI logins are listed under "+", with a Restore button to bring
  them back.
- A new "Refresh now" button in an account's Information tab reloads its
  organizations and deployments right away. A renamed Vercel team or GitHub
  organization used to keep its old name until DeployBar restarted.

[Full changes since 1.3.1-beta.1](https://github.com/friends-of-deploy/deploybar/compare/v1.3.1-beta.1...v1.3.1-beta.2)

## [1.3.1-beta.1] - 2026-11-27

DeployBar 1.3.1 beta 1 stops notifications about runs that finished long ago
and names notifications after pipelines.

### Notifications

- No more "done" notifications about old runs. When GitHub or Azure DevOps
  briefly failed to return a repository's runs, DeployBar forgot them and
  announced them again once they came back, even weeks after anything ran.
- Notifications now say "Pipeline done", "Pipeline failed", "Pipeline started"
  and "Pipeline canceled", since a run isn't always a deployment. The toggles
  in Settings use the same names.
- A finished run's badge says "Done" instead of "Ready".

[Full changes since 1.3.0](https://github.com/friends-of-deploy/deploybar/compare/v1.3.0...v1.3.1-beta.1)

## [1.3.0] - 2026-10-11

DeployBar 1.3 puts your deploys on the desktop and in Notification Center
with two new widgets, adds Azure DevOps Pipelines as a third source next to
Vercel and GitHub Actions, and makes the menu bar panel work on macOS 27.

### Widgets

- New **Project** widget for the desktop and Notification Center: small shows the
  project's status, medium its latest (or running) deploy, large its recent deploys.
- New **Projects** widget: several chosen projects side by side, or your most
  recently active ones.
- A running deploy shows a live timer; clicking a deploy opens its page.
- Widgets show what DeployBar last fetched, so they update while DeployBar is
  running. When it isn't, or when an account stops refreshing, they mark that
  data as out of date instead of showing it as current. macOS limits how often
  a widget can refresh, so a widget can briefly lag behind the menu.

### Azure DevOps

- Add an Azure DevOps account in Settings with a personal access token
  (Build, Code and Project and Team: Read; add User Profile: Read to follow
  every organization). Pipeline runs show up alongside your Vercel
  deployments and GitHub Actions runs, with notifications and a copyable
  error report for failed runs.
- Leave the organization empty to follow every organization the token can
  see, or name one when the token is limited to it.
- An Azure DevOps account has its own row in the source menu with the Azure
  DevOps icon, and its organizations are listed beneath it. Choosing the
  account row shows all of its organizations at once.
- Repositories appear in the Projects list with links to Pipelines, pull
  requests and repository settings.

### Menu bar panel on macOS 27

- On macOS 27 the panel's list can be scrolled, and its rows, tabs and buttons
  respond to clicks. Before, only a row's open-deployment icon did.
- On macOS 27 the panel uses the system's own background. macOS 26 and
  earlier look the same as before.

### Under the hood

- Each provider now lives behind one integration, which prepares DeployBar
  for new providers such as Azure DevOps.
- Vercel accounts added with a token now show their username before personal
  projects, as the Vercel CLI account already did.
- Choosing a scope in the menu only filters the list. It no longer clears that
  scope's warnings.
- Until its teams have loaded, a Vercel CLI account shows its personal
  projects first.

[Full changes since 1.2.2](https://github.com/friends-of-deploy/deploybar/compare/v1.2.2...v1.3.0)

## [1.3.0-beta.3] - 2026-10-09

DeployBar 1.3 beta 3 makes the menu bar panel work on macOS 27.

### Menu bar panel

- On macOS 27 the panel's list can be scrolled again, and its rows, tabs and
  buttons respond to clicks. Before, only a row's open-deployment icon did.
- On macOS 27 the panel uses the system's own background. macOS 26 and
  earlier look the same as before.

[Full changes since 1.3.0-beta.2](https://github.com/friends-of-deploy/deploybar/compare/v1.3.0-beta.2...v1.3.0-beta.3)

## [1.3.0-beta.2] - 2026-09-28

DeployBar 1.3 beta 2 fixes where Azure DevOps organizations appear in the
source menu.

### Source menu

- An Azure DevOps account now has its own row with the Azure DevOps icon, and
  its organizations are listed beneath it. They used to appear under the
  account above, so they looked like GitHub organizations.
- Choosing the Azure DevOps account row shows all of that account's
  organizations at once; the top bar then names the account.

[Full changes since 1.3.0-beta.1](https://github.com/friends-of-deploy/deploybar/compare/v1.3.0-beta.1...v1.3.0-beta.2)

## [1.3.0-beta.1] - 2026-09-28

DeployBar 1.3 beta 1 puts your deploys on the desktop and in Notification
Center with two new widgets, and adds Azure DevOps Pipelines as a third
source next to Vercel and GitHub Actions.

### Widgets

- New **Project** widget for the desktop and Notification Center: small shows the
  project's status, medium its latest (or running) deploy, large its recent deploys.
- New **Projects** widget: several chosen projects side by side, or your most
  recently active ones.
- A running deploy shows a live timer; clicking a deploy opens its page.
- Widgets update while DeployBar is running. When it isn't, or when an account
  stops refreshing, they mark that data as out of date instead of showing it
  as current.

### Azure DevOps

- Add an Azure DevOps account in Settings with a personal access token
  (Build, Code and Project and Team: Read; add User Profile: Read to follow
  every organization). Pipeline runs show up alongside your Vercel
  deployments and GitHub Actions runs, with notifications and a copyable
  error report for failed runs.
- Leave the organization empty to follow every organization the token can
  see, or name one when the token is limited to it.
- Repositories appear in the Projects list with links to Pipelines, pull
  requests and repository settings.

### Under the hood

- Each provider now lives behind one integration, which prepares DeployBar
  for new providers such as Azure DevOps.
- Vercel accounts added with a token now show their username before personal
  projects, as the Vercel CLI account already did.
- Choosing a scope in the menu only filters the list. It no longer clears that
  scope's warnings.
- Until its teams have loaded, a Vercel CLI account shows its personal
  projects first.

### About this beta

- Widgets show what DeployBar last fetched, so DeployBar has to be running
  for them to stay current. macOS limits how often a widget can refresh; if a
  widget lags behind the menu or clicks on it open the wrong page, please
  [open an issue](https://github.com/friends-of-deploy/deploybar/issues).

[Full changes since 1.2.2](https://github.com/friends-of-deploy/deploybar/compare/v1.2.2...v1.3.0-beta.1)

## [1.2.2] - 2026-09-27

DeployBar 1.2.2 keeps the menu responsive while it refreshes and makes
Settings open from every place that offers it.

### A menu that keeps up

- The menu no longer stalls while DeployBar refreshes an account connected
  through the GitHub CLI. The `gh` token used to be re-read for every
  organization on every refresh, holding up the menu each time, so with many
  organizations the list could stop scrolling and buttons stop responding.
  DeployBar now reads it once and refreshes it in the background.

### Settings that always open

- Settings in the menu bar icon's right-click menu opens Settings again. It
  had stopped doing anything on every supported version of macOS.
- Settings comes to the front when opened, including when its window is
  already open behind another app.

[Full changes since 1.2.1](https://github.com/friends-of-deploy/deploybar/compare/v1.2.1...v1.2.2)

## [1.2.1] - 2026-09-27

DeployBar 1.2.1 fixes a menu bar icon that could keep showing a deploy in
progress long after it had finished, and refreshes GitHub organizations much
more often while staying within GitHub's rate limit.

### An icon you can trust

- A finished run no longer leaves the icon on "deploying". Accounts with many
  GitHub organizations refresh each one in turn, and a run caught mid-build
  used to keep the icon busy until its organization came round again — up to
  a quarter of an hour. Runs still in progress are now re-checked individually
  on every refresh, so the icon settles within one interval.
- Only a build that is actually running shows "deploying". Queued runs, and
  GitHub runs waiting for an environment approval, no longer keep the icon busy.

### Faster, steadier GitHub refreshes

- GitHub organizations now share one repository listing per refresh instead of
  each listing every repository again, and each organization is budgeted by
  what it actually costs. Small organizations refresh together, so a full round
  of many organizations takes minutes rather than a quarter of an hour. The
  first round after installing is still conservative until DeployBar learns
  each organization's size; Settings shows the resulting interval.
- Refreshing by hand, waking your Mac, or switching sources between scheduled
  refreshes now spends only the share of GitHub's hourly allowance that time
  has earned, so frequent refreshes can't exhaust a limit your `gh` CLI shares.
- When GitHub rate-limits the repository listing, DeployBar waits for the next
  refresh instead of retrying it for every organization.
- Refreshes that overlap a slow one are combined into a single follow-up
  instead of queuing up behind each other.

[Full changes since 1.2.0](https://github.com/friends-of-deploy/deploybar/compare/v1.2.0...v1.2.1)

## [1.2.0] - 2026-09-20

DeployBar 1.2 makes getting started easier and brings your personal accounts,
GitHub organizations, and Vercel teams into one clearer view. It also adds more
control over notifications and optional, privacy-conscious crash reporting.

### A guided start

- A new three-step welcome window introduces DeployBar, shows detected accounts,
  and lets you choose notifications, launch at login, and crash reporting. New
  installations see it automatically; existing connected installations keep their
  usual startup. You can reopen the guide from General settings.
- The empty menu now explains how to connect an account and takes you straight
  to setup. GitHub and Vercel artwork makes accounts easier to recognize throughout
  the guide, source menu, and Settings.
- Token-based connections validate your GitHub or Vercel identity before saving
  credentials in Keychain, show actionable errors, and refresh after connecting.
  You can rename both token and CLI accounts without changing their credentials.
- The guide includes English and Polish copy and respects Reduce Motion.

### Accounts and organizations together

- Browse personal accounts, GitHub organizations, and Vercel teams from a flatter
  source menu, or choose All to combine your enabled sources.
- Each account has an Organizations settings tab. Turn individual organizations
  on or off and give them their own marker colors; organizations inherit the
  account color until you choose an override.
- Disabled organizations disappear immediately and stop contributing requests
  and notifications. Switching between individual sources uses already fetched data,
  without starting an unnecessary refresh.
- Polling rotates through larger sets of organizations, bounds concurrent work,
  and retains cached rows between turns. Settings shows the effective refresh
  interval so you can see when a larger account takes longer to update.
- Organization discovery works with fine-grained GitHub tokens and newly added
  token accounts. GitHub polling accounts for repository pagination and workflow
  fan-out, including when a short refresh interval needs to be slowed down.
- Restored and newly discovered scopes establish their own notification baseline,
  avoiding alerts for historical runs as the polling rotation reaches them.
  Disabling a scope also discards results still arriving from an earlier refresh.

### Notifications that fit your workflow

- Choose whether clicking a notification opens the deployment or workflow run,
  or the deployment's live URL. If no live URL is available, DeployBar opens the
  deployment or run instead.
- The notification's Mute action now lets you silence that event type everywhere
  or mute only the project. Muting a project's alerts does not hide its rows.
- Notification permission is requested when you explicitly enable notifications
  in onboarding or Settings, instead of interrupting app startup.

### Clearer status and native windows

- New menu bar badges distinguish success, failure, and signed-out states by
  shape. Opening the popover acknowledges completed outcomes; active builds keep
  their running indicator.
- Settings temporarily gives DeployBar a Dock icon, making its window easier to
  find and restore. Closing Settings returns it to its usual menu bar behavior.

### Optional crash reports

- Share crash reports is **off by default**, with the same preference available
  in onboarding and General settings. Enabling it sends sanitized technical crash
  reports through Sentry; turning it off stops collection and clears pending
  local reports.
- Reporting excludes account details, tokens, repository names, deployment URLs,
  and build logs. Application logs, usage analytics, session tracking, and
  performance tracing are not enabled.
- Release builds now preserve debugging symbols and upload them when Sentry is
  configured, so received crash reports can identify the failing code. Consent
  boundaries also prevent older reports from being sent after reporting is
  disabled and later enabled again.

### Release documentation

- The repository changelog now supplies the GitHub release notes and the in-app
  changelog through the update feeds, keeping all three descriptions consistent.
- A reusable repository release skill documents versioning, checks, publishing,
  and verification of GitHub, Sparkle, and Homebrew delivery.

[Full changes since 1.1.2](https://github.com/friends-of-deploy/deploybar/compare/v1.1.2...v1.2.0)
