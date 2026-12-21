/*
  Clicks through paths in the real quiz page, the way a visitor would, and reports what went wrong.
    1. node tools/test-flow.js --cover=paths.json      (paths that use every answer and reach every end)
    2. open the quiz page (e.g. http://localhost:8765/TaxerVoler/), paste this file in the browser console, then
       await playPaths(<content of paths.json>, { width: 375 })
  Each path is played in a fresh frame of the page at the given width: « Commencer », then each answer's
  button, then a check that the end page shows. The page's own saved progress is put back afterwards.
  Checks: every expected button is there, every answer moves to the next step, no step shows an error,
  nothing is wider than the screen, every image loads, and the path ends on the end page.
*/
async function playPaths(paths, { width = 1024, height = 800, store = 'taxervoler.v1' } = {}) {
  const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
  const until = async (fn, ms = 6000) => {
    for (const t = Date.now(); Date.now() - t < ms; await sleep(40)) { const v = fn(); if (v) return v; }
    return null;
  };
  const saved = localStorage.getItem(store);
  const frame = document.createElement('iframe');
  frame.style.cssText = `position:fixed;left:0;top:0;width:${width}px;height:${height}px;z-index:99999;border:0;background:#fff`;
  document.body.appendChild(frame);
  const report = { width, paths: paths.length, answers: 0, failures: [], overflow: [], images: new Set(), ends: {} };
  try {
    for (let p = 0; p < paths.length; p++) {
      const path = paths[p];
      const fail = (i, why) => report.failures.push(`path ${p + 1}, answer ${i + 1} (${path[i] ? path[i].join('/') : 'end'}): ${why}`);
      localStorage.removeItem(store);
      await new Promise((r) => { frame.onload = r; frame.src = `${location.pathname}?jeu=${p}`; });
      const doc = () => frame.contentDocument;
      const start = await until(() => doc().querySelector('[data-action="start"]'));
      if (!start) { fail(0, 'no start button'); continue; }
      start.click();
      let ok = true;
      for (let i = 0; i < path.length && ok; i++) {
        const [, answer] = path[i];
        const hash = `#etape-${i + 1}`;
        if (!(await until(() => frame.contentWindow.location.hash === hash && !doc().getElementById('view-quiz').hidden))) { fail(i, `not on ${hash}`); ok = false; break; }
        const button = await until(() => doc().querySelector(`#answers [data-choice="${CSS.escape(answer)}"]`));
        if (!button) {
          fail(i, `no button; question: ${doc().getElementById('step-ask').textContent.slice(0, 80)}; buttons: ${[...doc().querySelectorAll('#answers [data-choice]')].map((b) => b.dataset.choice).join(',')}`);
          ok = false;
          break;
        }
        if (doc().querySelector('#answers .problem')) fail(i, doc().querySelector('#answers .problem').textContent);
        if (doc().documentElement.scrollWidth > width + 1) report.overflow.push(`path ${p + 1}, step ${i + 1}: ${doc().documentElement.scrollWidth}px`);
        doc().querySelectorAll('#view-quiz img').forEach((img) => report.images.add(img.src));
        button.click();
        report.answers++;
      }
      if (!ok) continue;
      if (!(await until(() => !doc().getElementById('view-end').hidden))) { fail(path.length, 'end page not shown'); continue; }
      const title = doc().getElementById('end-title').textContent.trim();
      report.ends[title] = (report.ends[title] || 0) + 1;
      if (doc().documentElement.scrollWidth > width + 1) report.overflow.push(`path ${p + 1}, end: ${doc().documentElement.scrollWidth}px`);
      doc().querySelectorAll('#view-end img').forEach((img) => report.images.add(img.src));
    }
    const broken = [];
    for (const src of report.images) {
      const r = await fetch(src, { cache: 'no-store' }).catch(() => null);
      if (!r || !r.ok || !(r.headers.get('content-type') || '').startsWith('image/')) broken.push(src);
    }
    report.images = `${report.images.size} different images, ${broken.length} broken${broken.length ? `: ${broken.join(', ')}` : ''}`;
  } finally {
    frame.remove();
    if (saved === null) localStorage.removeItem(store); else localStorage.setItem(store, saved);
  }
  return report;
}
