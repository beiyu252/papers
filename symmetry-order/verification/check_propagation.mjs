// Independent checks for both panels of the propagation experiment.
import {readFileSync} from 'node:fs';
import {runInNewContext} from 'node:vm';
import assert from 'node:assert/strict';

const html=readFileSync(new URL('propagation.html',import.meta.url),'utf8');
const src=html.match(/\/\* BEGIN NUMERIC \*\/([\s\S]+?)\/\* END NUMERIC \*\//)[1];
const {radiusEstimate,echoAt}=runInNewContext(src+'\n({radiusEstimate,echoAt})');
let tests=0,scalars=0;
function same(a,b){
  assert.ok(Number.isFinite(a)&&Number.isFinite(b));
  assert.ok(Math.abs(a-b)<=2e-12*Math.max(Math.abs(b),1e-295),a+' vs '+b);
  scalars++;
}
for(const j of [0,.1,.8,1,1.7,2])for(const t of [0,.5,1,1.3,2]){
  for(let m=1;m<=18;m++)for(let w=1;w<=6;w++){
    const r=m/20,eps=10**(-w);
    let value=2/(1-r)*Math.exp(j*2*t/r);
    const list=[value];
    while(value>=eps){
      value*=r;
      list.push(value);
      assert.ok(list.length<315);
    }
    const cells=list.length-1;
    for(let k=0;k<=Math.max(24,cells+5);k++){
      if(k>=list.length)list.push(list[list.length-1]*r);
      const result=radiusEstimate(k,j,t,r,eps);
      same(result.E,list[k]);same(result.score,2*list[k]);
      same(result.cells,cells);same(result.b,2*j*t);
      assert.equal(result.met,k>=cells);
      tests++;
    }
  }
}
assert.equal(radiusEstimate(0,1,1,.5,.01).cells,15);
assert.equal(radiusEstimate(0,1,1,.25,.01).cells,10);
for(let k=1;k<=16;k++){
  // First two columns of the transition matrix at the leading site.
  // Work directly with products, without the logarithms of the page.
  let u=1,v=0;
  for(let m=0;m<k;m++){
    const angle=2**(-m-1);
    u*=Math.sin(angle);
    v=m===0?Math.cos(angle):v*Math.sin(angle);
  }
  const c=Math.cos(2**(-k-1));
  const lower=2*(u*c)*(v*c);
  assert.ok(lower>0);
  same(echoAt(k).L,lower);
  same(echoAt(k).logL,Math.log10(lower));
  if(k>1)assert.ok(echoAt(k).L<echoAt(k-1).L);
}
for(const a of [[1,-1,0,.5,.01],[1,1,3,.5,.1],[1,1,1,0,.01],
  [1,1,1,1,.1],[1,1,1,.5,0],[.5,1,1,.5,.01],[1,NaN,1,.5,.01]]){
  assert.throws(()=>radiusEstimate(...a),{name:'RangeError'});
}
for(const k of [0,-1,25,2.5,Infinity])assert.throws(()=>echoAt(k),{name:'RangeError'});
console.log('Checked '+tests+' radius settings, 16 response entries, '+scalars+' numerical comparisons and 12 invalid inputs.');
