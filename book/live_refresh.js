// Reloads an open page of the book quietly once a new build is published,
// then scrolls back to where the reader was. See live_refresh.py.
//
// The page reads _static/live_refresh.json (a few bytes) once a minute, and
// only while it is visible. The first answer is the build the page came from;
// a different one later means a new build is online. The page then waits until
// the reader has left it alone for a few seconds, is not typing in a field and
// has not started live code (Thebe), and reloads. A hidden tab reloads at once.
(() => {
  const source = document.currentScript?.src;
  if (!source || !window.fetch) return;
  const url = new URL('live_refresh.json', source);
  const POLL = 60_000;
  const QUIET = 10_000;
  const KEY = `live-refresh:${location.pathname}`;

  // Back where the reader was after our own reload.
  try {
    const saved = JSON.parse(sessionStorage.getItem(KEY) || 'null');
    sessionStorage.removeItem(KEY);
    if (saved && Date.now() - saved.at < 60_000) {
      const back = () => window.scrollTo(0, saved.y);
      if (document.readyState === 'complete') back();
      else window.addEventListener('load', back, { once: true });
    }
  } catch {}

  let base = null;
  let pending = false;
  let lastInput = Date.now();
  let lastCheck = 0;
  for (const type of ['scroll', 'wheel', 'keydown', 'pointerdown', 'touchstart']) {
    window.addEventListener(type, () => { lastInput = Date.now(); }, { passive: true, capture: true });
  }

  const busy = () => {
    const el = document.activeElement;
    if (el?.matches?.('input, textarea, select, [contenteditable]:not([contenteditable="false"])')) return true;
    if (document.querySelector('dialog[open], .thebe-cell, .thebelab-cell, .thebe-controls')) return true;
    return String(window.getSelection?.() ?? '') !== '';
  };

  const reloadWhenQuiet = () => {
    if (!pending) return;
    if (!document.hidden && (Date.now() - lastInput < QUIET || busy())) return;
    try {
      sessionStorage.setItem(KEY, JSON.stringify({ y: window.scrollY, at: Date.now() }));
    } catch {}
    location.reload();
  };

  const check = async () => {
    if (pending || document.hidden) return;
    lastCheck = Date.now();
    let build;
    try {
      const res = await fetch(url, { cache: 'no-cache' });
      if (!res.ok) return;
      build = (await res.json())?.build;
    } catch {
      return;
    }
    if (typeof build !== 'string') return;
    if (base === null) base = build;
    else if (build !== base) pending = true;
  };

  setInterval(() => {
    reloadWhenQuiet();
    if (Date.now() - lastCheck >= POLL) check();
  }, 2_000);
  document.addEventListener('visibilitychange', () => {
    if (!document.hidden && Date.now() - lastCheck >= 15_000) check();
  });
  check();
})();
