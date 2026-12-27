// Optional Node.js check of the numerical model in explore.html.
// The first script is the self-contained model, the second script is the UI.
// As with any source file, run this on a trusted checkout.
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { runInNewContext } from "node:vm";

const html = readFileSync(new URL("./explore.html", import.meta.url), "utf8");
const scripts = [...html.matchAll(/<script>([\s\S]*?)<\/script>/g)];
assert.equal(scripts.length, 2);
const { Model: m, examplesOK } = runInNewContext(
  scripts[0][1] + "\n;({ Model, examplesOK })",
  Object.create(null),
  { filename: "explore.html", timeout: 10000 }
);
assert.equal(examplesOK, true, "built-in checks failed");

let count = 0, rejected = 0, maxLabel = 0, maxEnergy = 0;
for (let j = 101; j <= 2000; ++j) {
  const u = j / 100;
  const target = m.triaxial(u, 3);
  // Case 27. Turn the ordinary setting into a negative test.
  const ordinary = m.gain(u, 0);
  assert.ok(Math.abs(ordinary.S - 5/6) < 1e-14);
  assert.equal(m.receive(ordinary.S, 0), null);
  ++rejected;
  for (let k = 1; k <= 40; ++k) {
    const lambda = k / 20;
    const { S, O } = m.gain(u, lambda);
    assert.ok(Math.abs(S + O - 1) < 1e-14);
    // Only the normalized symmetry gain and the setting cross this boundary.
    const out = m.receive(S, lambda);
    assert.ok(out && Number.isFinite(out.u) && Number.isFinite(out.E));
    assert.ok(out.q < 0 && 0 < out.p && out.p < out.r);
    maxLabel = Math.max(maxLabel, Math.abs(out.u - u));
    maxEnergy = Math.max(maxEnergy, Math.abs(out.E - target.E));
    ++count;
  }
  // Case 28. At both regular endpoints the two mass profiles agree.
  const a = m.graphMass(u, 0), b = m.graphMass(u, 1), c = m.graphMass(u, 2);
  assert.ok(a.m === a.flat && a.m === c.m && a.m > b.m);
  assert.ok(Math.abs(a.E - 2 * (a.m - b.m)) < 1e-13);
}
assert.equal(count, 76000);
assert.equal(rejected, 1900);
assert.ok(maxLabel < 1e-8 && maxEnergy < 1e-10);

// Case 29. Compare on both sides of the common unit slice.
let epochs = 0;
for (const u of [1.01, 2, 5, 10, 20]) {
  let last = Infinity;
  for (let j = -200; j <= 200; ++j) {
    const { logRatio, slow, fast, E } = m.transport(u, j / 100);
    assert.ok(E > 0 && E < last);
    assert.ok(Math.min(slow, fast) - 1e-12 <= logRatio);
    assert.ok(logRatio <= Math.max(slow, fast) + 1e-12);
    last = E;
    ++epochs;
  }
}

// Case 30. All errors here are in units of the transported positive gain.
let noise = 0;
for (let j = 10; j <= 100; ++j) {
  for (let factor = 1; factor <= 50; ++factor) {
    const d = m.tolerance(j / 10, factor);
    assert.ok(d.v > d.u && d.ratio > factor * factor);
    assert.ok(d.low < d.half && d.half < d.up);
    assert.ok(8 / (3 * d.u ** 2) < d.eps);
    ++noise;
  }
}
console.log("Positive settings, ordinary rejections, time samples, noisy pairs:",
  count, rejected, epochs, noise);
console.log("Maximum observed absolute discrepancies in u and E(3):", maxLabel, maxEnergy);
console.log("These sample checks do not bound general floating-point error.");
