// Scroll engine: every [data-pin] chapter gets --p (0..1) across its sticky run,
// and a few chapters turn that progress into discrete steps.
(() => {
  const $ = (s, r = document) => r.querySelector(s);
  const $$ = (s, r = document) => [...r.querySelectorAll(s)];
  const clamp = (v, a = 0, b = 1) => Math.min(b, Math.max(a, v));

  const chapters = $$('[data-pin]');
  const shotHero = $('#shotHero');
  const statesStage = $('#statesStage');
  const popStage = $('#popStage');
  const notes = $$('.notes li');
  const track = $('#track');
  const panels = $$('.panel');
  const notifyStage = $('#notifyStage');
  const banners = $$('.banner');
  const copied = $('.copied');

  // Split the manifesto into words so each can light up on its own.
  const manifesto = $('#manifesto');
  manifesto.innerHTML = manifesto.textContent.trim().split(/\s+/)
    .map(w => `<span class="w">${w}</span>`).join(' ');
  const words = $$('.w', manifesto);

  const progress = el => {
    const r = el.getBoundingClientRect();
    return clamp(-r.top / Math.max(1, r.height - innerHeight));
  };

  // Geometry that only changes on resize: how far the hero capture slides to centre, how far the track travels.
  function measure() {
    shotHero.style.transform = 'none';
    const s = shotHero.getBoundingClientRect();
    shotHero.style.transform = '';
    shotHero.style.setProperty('--cx', `${innerWidth / 2 - (s.left + s.width / 2)}px`);
    track.parentElement.parentElement.style.setProperty('--dist', Math.max(0, track.scrollWidth - innerWidth));
  }

  function frame() {
    for (const ch of chapters) ch.style.setProperty('--p', progress(ch).toFixed(4));

    // 2 · states: five equal stretches of scroll
    const sp = progress(statesStage.parentElement);
    const x = sp * 5;
    const i = Math.min(4, Math.floor(x));
    statesStage.dataset.state = i;
    statesStage.style.setProperty('--f', clamp(x - i).toFixed(3));

    // 3 · popover: entrance, then one note per stretch
    const pp = progress(popStage.parentElement);
    const step = pp < 0.2 ? 0 : pp < 0.38 ? 1 : pp < 0.56 ? 2 : pp < 0.74 ? 3 : 4;
    popStage.dataset.step = step;
    notes.forEach((li, n) => {
      li.classList.toggle('on', step >= n + 1);
      li.classList.toggle('now', step === n + 1);
    });

    // 4 · sources: panels dim as they move away from the centre
    for (const el of panels) {
      const r = el.getBoundingClientRect();
      const d = Math.abs(r.left + r.width / 2 - innerWidth / 2) / innerWidth;
      el.style.setProperty('--v', clamp(d * 1.6).toFixed(3));
    }

    // 5 · notifications: each banner slides in, older ones step down the stack
    const np = progress(notifyStage.parentElement);
    const k = [0.1, 0.34, 0.58].map(t => clamp((np - t) / 0.12));
    banners.forEach((b, n) => {
      b.style.setProperty('--k', k[n].toFixed(3));
      b.style.setProperty('--y', k.slice(n + 1).reduce((a, v) => a + v, 0).toFixed(3));
    });
    copied.style.setProperty('--c', clamp((np - 0.78) / 0.1).toFixed(3));
    notifyStage.style.setProperty('--alert', k[1] > 0.5 && k[2] < 0.5 ? '255, 69, 58' : k[2] >= 0.5 ? '48, 209, 88' : '96, 165, 250');

    // 6 · privacy: words light up one after another
    const mp = progress(manifesto.closest('[data-pin]'));
    const lit = mp * words.length * 1.25;
    words.forEach((w, n) => w.style.setProperty('--o', (0.14 + 0.86 * clamp(lit - n)).toFixed(3)));
  }

  let queued = false;
  const onScroll = () => {
    if (queued) return;
    queued = true;
    requestAnimationFrame(() => { queued = false; frame(); });
  };

  addEventListener('scroll', onScroll, { passive: true });
  addEventListener('resize', () => { measure(); frame(); });
  addEventListener('load', () => { measure(); frame(); });
  document.fonts?.ready.then(() => { measure(); frame(); });
  measure();
  frame();

  // Copy the Homebrew command.
  const btn = $('#copyBtn');
  btn.addEventListener('click', async () => {
    try {
      await navigator.clipboard.writeText($('#brewCmd').textContent);
      btn.textContent = 'Copied';
    } catch {
      btn.textContent = 'Select and copy';
    }
    setTimeout(() => { btn.textContent = 'Copy'; }, 1800);
  });
})();
