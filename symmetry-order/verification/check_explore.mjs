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

// Cases 31–42. Generated data are compared with direct expressions
// that bypass the display code and, for dust, with an independent sum.
let nonlinear = 0, gravity = 0, integrals = 0;
const close = (x,y,tol=1e-11) => {
  assert.ok(Number.isFinite(x)&&Number.isFinite(y));
  assert.ok(Math.abs(x-y)<=tol*Math.max(1,Math.abs(y)),[x,y].join(" vs "));
};
for (let i=0; i<=100; ++i) {
  const u=i/100, h=4*u-2;
  for(let j=0;j<=20;++j){
    const b=j/20;
    const signed=m.signedPair(h,b);
    if(j===0){
      assert.equal(signed.recovered,null);
      close(signed.zero,signed.neg);
      close(signed.pos,signed.neg);
    }else{
      close(signed.recovered,h);
    }
    const ch=m.channel(u,b);
    close(ch.first,ch.lost+ch.after);
    close(ch.lost,2*u*(1-u)*b*b);
    const sweep=m.jac(u,1+4*b);
    close(sweep.x*sweep.x,sweep.test);
    const x=m.cell(.75*h,1.5*b);
    const rates=[-.75*h*1.5*b,.75*h*1.5*b,-((.75*h)**2)];
    const trace=rates.reduce((a,c)=>a+c,0);
    close(x.plain**2,.6*trace*trace+1.2*rates.reduce((a,c)=>a+c*c,0));
    assert.ok(x.plain+1e-12>=x.lifted && x.lifted+1e-12>=x.trace);
    const v=m.kasnerVolume(2*u-1,2*b);
    assert.ok(v.slope>=-3 && v.slope<=-1);
    assert.ok(Math.min(v.low,v.high)-1e-12<=v.ratio && v.ratio<=Math.max(v.low,v.high)+1e-12);
    const mixture=m.spinMixture(u,3*b);
    close((mixture.raw+3*b)**2,9*b*b+(9+18*b)*u);
    assert.ok(mixture.gap>=-1e-12);
    ++nonlinear;

    const star=m.uniformStar(u,.05+.7*b);
    assert.ok(star.proper+1e-12>=star.sphere);
    const cap=m.caps(90*u,1.5+3.5*b);
    assert.ok(Math.abs(cap.err)<=cap.worst+1e-12 && Math.abs(cap.minimal)<=cap.delta+1e-12);
    const pair=m.twins(.5+1.5*u,.5+1.5*b);
    close(pair.first.mass,pair.first.direct);
    close(pair.second.mass,pair.second.direct);
    const box=m.tidalBox(.25+.75*u,.08+.04*b);
    assert.ok(Math.abs(box.mass-box.est)<=box.rad+1e-12);
    const dust=m.flow(2*u,10**(2*b-1));
    close(dust.mass,dust.fraction*dust.E);
    close(dust.layer,2*dust.f**2*dust.fp/3);
    close(dust.S+dust.O,1);
    assert.ok(dust.A>0);
    if(u>.5)close(dust.H,-dust.U/2);
    const rc=m.oneReport(2*u-1,.95+.1*b);
    close(rc.residual,rc.expected);
    if(j===10)close(rc.estimate,1024/30375);
    if(rc.stored<rc.S)assert.equal(rc.estimate,null);
    else close(rc.estimate**2,rc.E**2+5*rc.residual/36);
    ++gravity;
  }
}
for(const t of [0.1,1,10])for(const q of [1,2,3,4]){
  const N=2048, step=1/N;
  let total=0;
  for(let i=0;i<=N;++i){
    const y=i*step, weight=i===0||i===N?1:i%2===0?2:4;
    total+=weight*(q*y**(q-1))*m.flow(y**q,t).layer;
  }
  close(total*step/3,1024/30375,2e-11);
  ++integrals;
}
console.log("Nonlinear trials, gravitational trials and weighted shell integrals:",nonlinear,gravity,integrals);
console.log("These sample checks do not bound general floating-point error.");
