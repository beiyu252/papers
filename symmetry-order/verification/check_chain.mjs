// Independently track the two occupied sites and the longitudinal spectrum.
// Run node check_chain.mjs inside verification.
import {readFileSync} from 'node:fs';
import {runInNewContext} from 'node:vm';
import assert from 'node:assert/strict';

const page = readFileSync(new URL('chain.html', import.meta.url), 'utf8');
const src = page.match(/\/\* BEGIN NUMERIC \*\/([\s\S]+?)\/\* END NUMERIC \*\//)[1];
const compute = runInNewContext(src+'\nchain');
let checks=0, tests=0;
const same = (a,b) => {
  assert.ok(Number.isFinite(a) && Number.isFinite(b));
  assert.ok(Math.abs(a-b) <= 1e-12 * Math.max(1,Math.abs(a),Math.abs(b)), a+' vs '+b);
  checks++;
};

for(let n=1;n<=24;n++){
  const state=Array(25).fill(0);
  state[0]=1; state[1]=-1;
  for(let i=0;i<n;i++) [state[i],state[i+1]]=[state[i+1],state[i]];
  assert.equal(state[0],-1);
  assert.equal(state[n],1);
  for(let k=1;k<=25;k++){
    const both=state.slice(0,k).filter(x=>x!==0).length===2;
    for(const a of [.5,.65,1,1.5,2.75,3.95,4]){
      for(const l of [-2,-1.25,-1,-.9,-.1,0,.3,1,1.95,2]){
        const q=compute(n,k,a,l);
        const t=[2/(a*a),4/(a*a)],x=(t[0]+t[1])/2;
        const D=t.reduce((acc,y)=>acc+(x+l*y)*(x+l*y),0)/2;
        const I=both ? .5 : 0;
        same(q.I,I);same(q.success,(1+2*I)/2);
        assert.equal(q.visible,both);
        same(q.D,D);same(q.rho,x);same(q.variance,((t[1]-t[0])/2)**2);
        same(q.energy,x*2*Math.PI*Math.PI*a*a*a);
        same(q.S,I/(1+D));same(q.S+q.O,I);same(q.O,D*q.S);
        same(q.s+q.o,.5);same(q.o,q.s*D);
        tests++;
      }
    }
  }
}
for(const row of [[0,3,1,0],[2,0,1,0],[1.5,4,1,1],[2,3,0,1],
                 [2,3,Infinity,1],[2,3,1,NaN]]){
  assert.throws(()=>compute(...row),/Invalid settings/);
}
console.log('Checked '+tests+' cutoff and calibration cases, '+checks+
  ' scalar comparisons and 6 invalid inputs.');
