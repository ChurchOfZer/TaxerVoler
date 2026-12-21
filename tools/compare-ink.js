/*
  Lists the sentences of the old Ink story (TiT/taxationistheftbot_FR.js) that are not found word for word in the
  new config, to check that nothing was lost in the conversion (the differences should all be deliberate fixes).
    node tools/compare-ink.js
*/
'use strict';
const fs = require('fs');
const path = require('path');

const root = path.join(__dirname, '..');
const ink = fs.readFileSync(path.join(root, 'TiT', 'taxationistheftbot_FR.js'), 'utf8').replace(/^\uFEFF?var storyContent = \uFEFF?/, '').replace(/;\s*$/, '');
const story = JSON.parse(ink);
const config = fs.readFileSync(path.join(root, 'site', 'conversation.json'), 'utf8');

// Every "^text" string of the compiled story.
const texts = [];
(function walk(v) {
  if (typeof v === 'string') { if (v.startsWith('^') && v.trim().length > 2) texts.push(v.slice(1)); }
  else if (Array.isArray(v)) v.forEach(walk);
  else if (v && typeof v === 'object') Object.values(v).forEach(walk);
})(story.root);

const norm = (s) => s.toLowerCase()
  .replace(/<a [^>]*>|<\/a>|<\/?i>|<br\/?>/g, ' ')
  .replace(/\[([^\]]*)\]\([^)]*\)/g, '$1')
  .replace(/[’']/g, "'")
  .replace(/[^a-zà-ÿœ0-9']+/g, ' ')
  .trim();
const haystack = norm(JSON.parse(config).nodes.concat(JSON.parse(config).meta).map((x) => JSON.stringify(x)).join(' ')
  .replace(/\\n/g, ' '));

const missing = [];
for (const t of texts) {
  // Compare sentence by sentence, so a fixed typo only flags its own sentence.
  for (const sentence of t.split(/(?<=[.!?])\s+/)) {
    const n = norm(sentence);
    if (n.split(' ').length < 2) continue;
    if (!haystack.includes(n)) missing.push(sentence.trim());
  }
}
console.log(`${texts.length} text pieces in the Ink story, ${missing.length} sentences not found as is:`);
for (const m of [...new Set(missing)]) console.log(`- ${m}`);
