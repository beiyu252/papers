// Independent computations for the four panels of control.html.
// Node.js built-ins only. Numerical agreement is separate from the Lean audit.
import {readFileSync} from 'node:fs';
import {runInNewContext} from 'node:vm';
import assert from 'node:assert/strict';

const html=readFileSync(new URL('control.html',import.meta.url),'utf8');
const program=html.match(/\/\* BEGIN NUMERIC \*\/([\s\S]+?)\/\* END NUMERIC \*\//);
assert(program);
const {clocks,marker,branch,triaxial}=runInNewContext(program[1]+'\n({clocks,marker,branch,triaxial})');
const ids=[...html.matchAll(/\bid="([^"]+)"/g)].map(x=>x[1]);
assert.equal(new Set(ids).size,ids.length);
for(const [_,key] of html.matchAll(/(?:\b(?:for|aria-controls|aria-labelledby))="([^"]+)"/g))assert(ids.includes(key));
assert.equal((html.match(/type="range"/g)||[]).length,7);
assert.equal((html.match(/\.lean#L\d+/g)||[]).length,16);
assert(!/<script[^>]+src=|<link |@import|fetch\(|XMLHttpRequest/i.test(html));
const totals={clock:0,mark:0,history:0,shear:0};
let n=0,group;
function eq(a,b,tol=3e-12){
  assert.ok(Number.isFinite(a)&&Number.isFinite(b),'Nonfinite output');
  assert.ok(Math.abs(a-b)<=tol*Math.max(1,Math.abs(b)),a+' != '+b);
  n++;
}
group='clock';
let elapsed=0;
for(let i=0;i<=14;i++){
  const mult=2**i;
  for(let s=0;s<=200;s++){
    const tau=s/100, x=clocks(i,tau);
    eq(x.plain,2*i+tau);
    eq(x.fast,elapsed+tau/mult);
    eq(x.fast+x.remaining,4);
    eq(x.gap,1/mult-1/(2*mult));
    eq(x.pos,x.plain/2);
    const u=Math.max(0,Math.min(tau-1,1));
    const f=t=>3*(t-t*t);
    // Integral of a quadratic on the active portion, by Simpson.
    eq(x.area,u*(f(0)+4*f(u/2)+f(u))/6);
    eq(x.freq,f(u));
    const prob=i===0?0.5:0.75;
    const signal=f(u)*Math.PI;
    const a=4*Math.PI*Math.log(2)+(2*prob-1)*signal;
    const pair=[a-signal,a+signal], mean=prob*pair[0]+(1-prob)*pair[1];
    eq(mean,4*Math.PI*Math.log(2));
    eq(x.variance,prob*(pair[0]-mean)**2+(1-prob)*(pair[1]-mean)**2);
    if(s>100)assert(x.fast-elapsed>=x.gap);
    totals[group]++;
  }
  elapsed+=2/mult;
  eq(clocks(i,2).fast,clocks(i+1,0).fast);
}
group='mark';
for(let j=0;j<=100;j++)for(let k=0;k<=100;k++){
  const p=j/100,D=k/20, m=marker(p,D);
  // Recompute the two optimal quadratic gains in the two orthogonal directions.
  const norm=1-p*p,c=1/(1+D);
  const even=c*norm-(1+D)*c*c*norm/2;
  const odd=D*c*norm-(D*D+D)*c*c*norm/2;
  eq(m.S,even);eq(m.O,odd);eq(m.I,even+odd);
  eq(m.recovered,p);eq(m.M,9.8*p+12.2*(1-p));
  eq((m.M-6.9)/0.1,53-24*m.recovered);
  totals[group]++;
}
group='history';
for(let i=-400;i<=400;i++)for(const d of [-1,0,1]){
  const t=i/100,x=branch(d,t), r=x.radius,u=Math.max(0,d*t);
  eq(x.energy,(19*r+41*r)/60+r*(r-1)**1.5);
  eq(x.speed,d*u**3/64);eq(x.acc,3*u*u/64);
  eq(x.phase,t+d*u**5/1280);
  eq(x.rho,3*(1+x.speed*x.speed)/(r*r));
  eq(x.pressure,-(1+(r-1)**1.5+1.5*r*Math.sqrt(r-1))/(r*r),2e-8);
  if(d*t<=0)assert.deepEqual(x,branch(0,t));
  assert(x.rho>Math.abs(x.pressure));
  assert(x.phase>branch(d,t-0.001).phase);
  if(i%50===0){
    const h=1e-5, D=k=>(branch(d,t+h)[k]-branch(d,t-h)[k])/(2*h);
    eq(D('phase'),r,1e-8);
    eq(D('energy'),-x.pressure*r*r*x.speed,1e-8);
  }
  totals[group]++;
}
group='shear';
for(let i=0;i<=150;i++)for(let j=0;j<=200;j++){
  const a=i/100,k=j/10,x=triaxial(a,k);
  const [h1,h2,h3]=x.h, [d1,d2,d3]=x.d, th=h1+h2+h3;
  const Q=h1*h2+h2*h3+h3*h1;
  eq(h2-h1,a);eq(h3-h2,a);eq(Q,11);
  eq(x.M,6.9+41/10);eq(x.mdot,-(141*h1+282*h2+423*h3)/100);
  const p=[1.41,2.82,4.23];
  for(let z=0;z<3;z++){
    // Spatial Einstein equation in the plane transverse to the axis.
    const b=(z+1)%3,c=(z+2)%3;
    eq(-(x.d[b]+x.d[c]+x.h[b]**2+x.h[c]**2+x.h[b]*x.h[c]),p[z]);
  }
  const w=[h2*h3,h3*h1,h1*h2];
  const dw=[d2*h3+h2*d3,d3*h1+h3*d1,d1*h2+h1*d2];
  const varJ=1.2*w.reduce((sum,b)=>sum+(b-Q/3)**2,0);
  const qdot=dw.reduce((u,v)=>u+v);
  const dvar=2.4*dw.reduce((sum,b,n)=>sum+(w[n]-Q/3)*b,0);
  eq(qdot,x.mdot-th*Q);eq(varJ,x.spread);
  const root=Math.sqrt((k+Q)**2+varJ);
  eq(x.E,root-k);
  eq(x.edot,th*x.E+((k+Q)*qdot+dvar/2)/root);
  eq((x.E-x.M)*(x.E+x.M+2*k),varJ);
  eq(x.powerGap,x.edot-x.mdot);eq(x.gap,x.E-x.M);
  if(i===0){eq(x.gap,0);eq(x.powerGap,0)}
  else {assert(x.gap>0);eq((varJ/x.gap-x.E-x.M)/2,k,3e-10)}
  totals[group]++;
}
const example=triaxial(1,0);
eq(example.spread,52/5);eq(example.E,Math.sqrt(657/5));
eq(example.mdot,-987/50);eq(example.edot,-61029/(250*Math.sqrt(657/5)));
console.log('Control page checks passed',totals,'numeric comparisons',n);
