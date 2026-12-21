// Checks quiz generation in sura-quiz/index.html. Run: npm test
const assert = require('assert');
const html = require('fs').readFileSync(__dirname + '/../sura-quiz/index.html', 'utf8');
const js = [...html.matchAll(/<script>([\s\S]*?)<\/script>/g)].pop()[1];
const m = { exports: {} };
new Function('module', js)(m); // also runs the page's own data checks (114 suras, 6236 verses, ...)
const { build, poolOf, TOPICS, typesOf, setSt } = m.exports;

for (const [topic] of TOPICS) for (const sel of [[30], [1, 2, 3, 4, 5], [2], [26, 27, 28, 29, 30]]) for (const count of [15, 20, 25]) {
  setSt({ sel, topic, count });
  const qs = build(), pool = poolOf(sel), allowed = typesOf(topic);
  assert.strictEqual(qs.length, count, `${topic} juz ${sel}: ${qs.length} questions, wanted ${count}`);
  assert(qs.every(q => allowed.includes(q.t)), `${topic}: question type outside the topic`);
  assert(qs.every(q => pool.some(s => s.n === q.n)), `${topic}: sura outside the selected ajza'`);
  const first = qs.slice(0, Math.min(pool.length, count)).map(q => q.n);
  assert.strictEqual(new Set(first).size, first.length, `${topic} juz ${sel}: a sura repeated before all suras came up`);
}
setSt({ sel: [], topic: 'all', count: 15 }); assert.strictEqual(build().length, 0, 'no ajza selected');
setSt({ sel: [30], topic: null, count: 15 }); assert.strictEqual(build().length, 0, 'no topic selected');
console.log('quiz tests pass');
