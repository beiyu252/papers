// Numerical checks of the offline supplement. No network or browser needed.
// Run node check_channel.mjs in verification.
import {readFileSync} from 'node:fs';
import {runInNewContext} from 'node:vm';
import assert from 'node:assert/strict';

const html = readFileSync(new URL('channel.html', import.meta.url), 'utf8');
const body = html.match(/<script id="math">([\s\S]*?)<\/script>/)[1];
const {sphere, torus} = runInNewContext(body + '\n({sphere,torus})');
let checks = 0;
function near(x, y) {
  assert.ok(Number.isFinite(x) && Number.isFinite(y), 'nonfinite result');
  assert.ok(Math.abs(x-y) <= 8e-12 * Math.max(1,Math.abs(x),Math.abs(y)), x+' vs '+y);
  checks++;
}

let spheres=0, tori=0;
for (const t of [0,1e-10,0.02,0.5,Math.LN2,1,1.25,1.5,1.6]) {
  for (const lambda of [0,0.01,0.37,0.5,1,1.5,2]) {
    const p=sphere(t,lambda), r=(2+t)/2, q=Math.exp(-2*lambda*t);
    const E=15/2*Math.PI*Math.PI*r;
    near(p.current,7*q/32);
    near(p.nu,(9+7*q)/16);
    near(p.z2,9/16);
    near(p.rho*r*r,3.75);
    near(p.E,E);
    near(p.trueFour,E);
    near(p.truePolar,E);
    near(p.oldFour,E/q);
    near(p.oldPolar,E*(12+Math.sqrt(16-7*q))/15);
    for (const [j,row] of p.rows.entries()) {
      const b=(j>1?-1:1)/r**2+1;
      // Mean squared value plus variance in the fixed source.
      const cost=(b*3.75+(j%2?-1:1))**2+7*b*b/16;
      near(row.cost,cost);
      near(row.S*(1+cost),p.current);
      near(row.O,row.S*cost);
      near(row.S+row.O,p.current);
    }
    spheres++;
  }
}

// Average the squares on the six icosahedral axes, independently
// of the closed formula used by the interactive control.
const phi=(1+Math.sqrt(5))/2;
const axes=[[0,1,phi],[0,1,-phi],[1,phi,0],[1,-phi,0],[phi,0,1],[phi,0,-1]];
const rates=[-2,-1,-.35,0,.05,.75,1,2];
for(const a of [[1,1,1],[.25,2,.7],[2,2,2]]) {
  for(const x of rates) for(const y of rates) for(const z of rates) {
    const b=[y*z,z*x,x*y], q=x*y+x*z+y*z;
    const V=a[0]*a[1]*a[2];
    const power=axes.map(axis=>3*axis.reduce((s,h,i)=>s+h*h*b[i],0)/(1+phi**2))
                    .reduce((s,r)=>s+r*r/6,0);
    let last=Infinity;
    for(const k of [0,.05,.2,1,2,4]) {
      const p=torus(a,[x,y,z],k);
      near(p.volume,V);
      near(p.q,q);
      near(p.v,power-q*q);
      near(p.energy,V*(Math.sqrt(k*k+2*k*Math.abs(q)+power)-k));
      assert.ok(0<=p.energy && p.energy<=last+1e-11);
      last=p.energy;
      tori++;
    }
  }
}
const aa=[1,1,1];
const iso=torus(aa,[1,1,1],0), other=torus(aa,[2,1,0],0);
near(iso.expansion,other.expansion);
near(iso.energy,3);
near(other.v,16/5);
near(other.energy,Math.sqrt(36/5));
near(torus(aa,[0,0,0],2).energy,0);
near(sphere(Math.LN2,1).oldFour,4*sphere(Math.LN2,1).E);
console.log('Checked '+spheres+' dephasing and '+tori+' torus cases, '+checks+' scalar comparisons.');
