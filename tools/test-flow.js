/*
  Plays every possible path through a conversation config and reports what it finds.
    node tools/test-flow.js [site/conversation.json] [--examples] [--cover=paths.json]
  Fails (exit 1) on a config error, a dead end (a step with no way on that is not an end), an answer or step
  that no path ever uses, or an end that no path reaches.
*/
'use strict';
const fs = require('fs');
const path = require('path');
const FlowEngine = require(path.join(__dirname, '..', 'site', 'flow-engine.js'));

const file = process.argv.slice(2).find((a) => !a.startsWith('--')) || path.join(__dirname, '..', 'site', 'conversation.json');
const config = JSON.parse(fs.readFileSync(file, 'utf8'));

const { errors, warnings } = FlowEngine.check(config);
for (const w of warnings) console.log(`warning: ${w}`);
if (errors.length) { for (const e of errors) console.log(`ERROR: ${e}`); process.exit(1); }

const engine = FlowEngine.create(config);

// Two states behave the same from now on when they agree on what can still matter: the current step, the
// variables, the visit counts that conditions test (capped above their thresholds), and which "once" answers were
// used, for the steps still reachable (following answers not yet used up). Keying on that keeps the search exact
// while merging the many orders in which a visitor can explore the same arguments.
const visitCap = new Map();
const noteVisits = (list) => { for (const c of list || []) if (c && typeof c.visits === 'string') visitCap.set(c.visits, Math.max(visitCap.get(c.visits) || 0, (c.min || 0) + 1, (c.max || 0) + 1)); };
for (const n of config.nodes) {
  for (const r of n.redirects || []) noteVisits(r.if);
  for (const c of n.choices || []) noteVisits(c.if);
}
function key(s) {
  const reach = new Set([s.nodeId]);
  const queue = [s.nodeId];
  while (queue.length) {
    const n = engine.nodes.get(queue.shift());
    if (!n) continue;
    const out = (n.choices || []).filter((c) => !(c.once && s.taken[`${n.id}/${c.id}`])).map((c) => c.next)
      .concat(n.next || [], (n.redirects || []).map((r) => r.go));
    for (const id of out) if (!reach.has(id)) { reach.add(id); queue.push(id); }
  }
  const parts = [s.nodeId, JSON.stringify(Object.entries(s.vars).sort())];
  for (const id of [...reach].sort()) {
    const n = engine.nodes.get(id);
    const used = (n && n.choices || []).filter((c) => c.once && s.taken[`${id}/${c.id}`]).map((c) => c.id);
    if (used.length) parts.push(`${id}:${used.join(',')}`);
    if (visitCap.has(id)) parts.push(`${id}#${Math.min(s.visits[id] || 0, visitCap.get(id))}`);
  }
  return parts.join('|');
}

const usedChoices = new Set();
const usedNodes = new Set();
const endings = new Map(); // "node <- reply" -> example path
const deadEnds = [];
const problems = [];
let states = 0;
let longest = [];

// Depth-first over distinct states; `trail` is the list of answers that led here.
const seen = new Set();
const stack = [{ state: engine.first(), trail: [] }];
while (stack.length) {
  const { state, trail } = stack.pop();
  if (state.error) { problems.push(`${state.error} (after ${trail.join(' > ')})`); continue; }
  if (state.node.end) {
    const via = state.via ? `${state.via.nodeId}/${state.via.choice.id}` : '(start)';
    const label = `${state.nodeId} via ${via}`;
    if (!endings.has(label) || endings.get(label).length > trail.length) endings.set(label, trail);
  }
  const k = key(state);
  if (seen.has(k)) continue;
  seen.add(k);
  states++;
  usedNodes.add(state.nodeId);
  if (trail.length > longest.length) longest = trail;
  if (state.node.end) continue;
  const options = engine.choices(state);
  if (!options.length) { deadEnds.push(`${state.nodeId} after ${trail.join(' > ')}`); continue; }
  // Text checks on every reachable screen: the question and replies must render without a missing variable.
  const ask = engine.askOf(state);
  if (/\{\{|\}\}/.test(ask) || /\s\s/.test(ask.replace(/\n/g, ' '))) problems.push(`Odd question text at ${state.nodeId}: ${ask}`);
  for (const c of options) {
    usedChoices.add(`${state.nodeId}/${c.id}`);
    const next = engine.choose(state, c.id);
    stack.push({ state: next, trail: [...trail, `${state.nodeId}/${c.id}`] });
  }
}

const allChoices = config.nodes.flatMap((n) => (n.choices || []).map((c) => `${n.id}/${c.id}`).concat(n.next !== undefined && !(n.choices || []).length ? [`${n.id}/${FlowEngine.NEXT}`] : []));
const unusedChoices = allChoices.filter((c) => !usedChoices.has(c));
const unusedNodes = config.nodes.map((n) => n.id).filter((id) => !usedNodes.has(id));

console.log(`${states} distinct states, ${config.nodes.length} steps, ${allChoices.length} answers.`);
console.log(`Longest path: ${longest.length} answers.`);
console.log(`Ways to reach an end (${endings.size}):`);
for (const [label, trail] of endings) console.log(`  ${label}  [${trail.length} answers]`);
if (unusedChoices.length) console.log(`Answers no path can use: ${unusedChoices.join(', ')}`);
if (unusedNodes.length) console.log(`Steps no path reaches: ${unusedNodes.join(', ')}`);
if (deadEnds.length) console.log(`Dead ends (${deadEnds.length}):\n  ${deadEnds.slice(0, 10).join('\n  ')}`);
if (problems.length) console.log(`Problems (${problems.length}):\n  ${[...new Set(problems)].slice(0, 10).join('\n  ')}`);

// One short example path per end, handy for manual testing in the browser.
if (process.argv.includes('--examples')) {
  for (const [label, trail] of endings) console.log(`\n${label}:\n  ${trail.join('\n  ')}`);
}

// --cover=file.json: writes paths that, together, use every answer and reach every end, each path played to an
// end. A path is a list of [stepId, answerId]; tools/play-paths.js clicks through them in the real page.
const coverArg = process.argv.find((a) => a.startsWith('--cover='));
if (coverArg) {
  // Breadth-first, so every state keeps a shortest way to reach it.
  const bfsSeen = new Map();
  const order = [];
  const first = engine.first();
  bfsSeen.set(key(first), { state: first, trail: [] });
  order.push(key(first));
  for (let i = 0; i < order.length; i++) {
    const { state, trail } = bfsSeen.get(order[i]);
    if (state.error || state.node.end) continue;
    for (const c of engine.choices(state)) {
      const next = engine.choose(state, c.id);
      const k = key(next);
      if (!bfsSeen.has(k)) { bfsSeen.set(k, { state: next, trail: [...trail, [state.nodeId, c.id]] }); order.push(k); }
    }
  }
  // From a state, the shortest list of answers to an end.
  const toEnd = (start) => {
    const queue = [{ state: start, trail: [] }];
    const done = new Set([key(start)]);
    while (queue.length) {
      const { state, trail } = queue.shift();
      if (state.node && state.node.end) return trail;
      if (state.error) continue;
      for (const c of engine.choices(state)) {
        const next = engine.choose(state, c.id);
        const k = key(next);
        if (!done.has(k)) { done.add(k); queue.push({ state: next, trail: [...trail, [state.nodeId, c.id]] }); }
      }
    }
    return null;
  };
  const covered = new Set();
  const endsCovered = new Set();
  const paths = [];
  const addPath = (p) => {
    paths.push(p);
    let s = engine.first();
    for (const [n, c] of p) { covered.add(`${n}/${c}`); s = engine.choose(s, c); }
    endsCovered.add(`${s.nodeId} via ${s.via ? `${s.via.nodeId}/${s.via.choice.id}` : '(start)'}`);
  };
  for (const k of order) {
    const { state, trail } = bfsSeen.get(k);
    if (state.error || state.node.end) {
      const label = state.node && state.node.end ? `${state.nodeId} via ${state.via ? `${state.via.nodeId}/${state.via.choice.id}` : '(start)'}` : null;
      if (label && !endsCovered.has(label)) addPath(trail);
      continue;
    }
    for (const c of engine.choices(state)) {
      if (covered.has(`${state.nodeId}/${c.id}`)) continue;
      const rest = toEnd(engine.choose(state, c.id));
      if (rest) addPath([...trail, [state.nodeId, c.id], ...rest]);
    }
  }
  fs.writeFileSync(coverArg.slice('--cover='.length), JSON.stringify(paths));
  const missing = allChoices.filter((c) => !covered.has(c));
  console.log(`\nCover: ${paths.length} paths, ${paths.reduce((t, p) => t + p.length, 0)} answers in all, ${endsCovered.size} ways to reach an end${missing.length ? `, missing ${missing.join(', ')}` : ''}.`);
}

const failed = unusedChoices.length || unusedNodes.length || deadEnds.length || problems.length || !endings.size;
process.exit(failed ? 1 : 0);
