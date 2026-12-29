// Six panels in network.html. Node.js built-ins only.
// These finite arithmetic checks complement the Lean proofs.
import {readFileSync} from 'node:fs';
import {runInNewContext} from 'node:vm';
import assert from 'node:assert/strict';

const html=readFileSync(new URL('network.html',import.meta.url),'utf8');
const program=html.match(/\/\* BEGIN NUMERIC \*\/([\s\S]+?)\/\* END NUMERIC \*\//);
assert(program);
const {fading,meeting,servo,flash,axes,windowWork}=runInNewContext(
  program[1]+'\n({fading,meeting,servo,flash,axes,windowWork})');
const ids=[...html.matchAll(/\bid="([^"]+)"/g)].map(x=>x[1]);
assert.equal(new Set(ids).size,ids.length);
for(const [_,key] of html.matchAll(/(?:\b(?:for|aria-controls|aria-labelledby))="([^"]+)"/g))
  assert(ids.includes(key));
assert.equal((html.match(/type="range"/g)||[]).length,13);
assert.equal((html.match(/\.lean#L\d+/g)||[]).length,24);
assert(!/<script[^>]+src=|<link |@import|fetch\(|XMLHttpRequest/i.test(html));
const totals={contrast:0,merger:0,ports:0,front:0,rates:0,window:0};
let n=0;
function near(a,b,tol=4e-12){
  assert.ok(Number.isFinite(a)&&Number.isFinite(b),'Nonfinite output');
  assert.ok(Math.abs(a-b)<=tol*Math.max(1,Math.abs(b)),a+' != '+b);
  n++;
}
for(let i=0;i<=18;i++){
  const x=fading(i), K=2**i,J=-2*K*(1-x.d);
  near(2*K+J,1);near(2*K-J,x.speed*x.speed);
  near(x.f*x.d,1);near(x.f*x.time,2);
  near(fading(i+1).time,x.time-x.d);
  assert(x.speed>1);
  totals.contrast++;
}
for(let i=-400;i<=0;i++)for(let k=-40;k<=40;k++){
  const t=i/100,x=k/20,h=1e-5;
  const y=meeting(t,x),P=y.P, N=1/Math.sqrt(Math.sqrt(P));
  const Dx=(meeting(t,x+h).P-meeting(t,x-h).P)/(2*h);
  const Dt=(meeting(t+h,x).P-meeting(t-h,x).P)/(2*h);
  const Div=(meeting(t,x+h).j-meeting(t,x-h).j)/(2*h);
  near(Dt+Div,0,6e-9);
  near(x+Dx/(4*P**1.5),y.a,2e-9);
  near(16*P**2.5*(1-Math.sqrt(P))-Dx*Dx+(Dt/N)**2,y.delta,3e-9);
  near((meeting(t+h,x).a-meeting(t-h,x).a)/(2*h),y.v,2e-9);
  assert(Math.abs(y.j)<P*N);
  if(t>=-1)assert(y.a===0&&y.j===0&&y.delta===0);
  totals.merger++;
}
for(let i=-100;i<=100;i++)for(let k=0;k<=100;k++)for(const m of [0,.2,1,4]){
  const u=i/100,t=k/100,x=servo(u,t,m);
  const A=x.a,z=A+Math.PI*u,C=Math.cos(z/2),S=Math.sin(z/2);
  const count=(5-2*Math.sin(A))*C*C/8+(5+2*Math.sin(A))*S*S/8+Math.cos(A)*S*C/2;
  near(count,x.p);near(1-count,x.q);near(2*count-1,x.F);
  near((servo(u+.5,t,m).F-servo(u-.5,t,m).F)/2,x.d);
  near(x.b*x.b-x.a*x.a,Math.PI**2*t);
  near(x.s+x.o,.5);
  const e=t===0?0:1/(1+m);
  near(x.s,e-(1+m)*e*e/2);
  near(x.o,(1-e)**2/2+m*e*e/2);
  assert(x.p>0&&x.q>0&&Math.abs(x.d)<=1);
  totals.ports++;
}
// Independent quadrature of the lapse.
function simpson(f,a,b,N){
  const h=(b-a)/N;
  let s=f(a)+f(b);
  for(let j=1;j<N;j++)s+=(j%2===1?4:2)*f(a+j*h);
  return h*s/3;
}
for(let n=0;n<=10;n+=2)for(let j=2;j<=1024;j+=2){
  const z=flash(n,j);
  near(z.lapse,simpson(x=>Math.sqrt(1+x*x),j,j+1,512),2e-11);
  near(z.f*z.lapse,z.clock);
  if(j>=2**n){
    near(z.clock*Math.PI*2**(-n),Math.PI/2);
    assert(z.active&&z.f<=.5);
    if(j===2**n)assert(z.f>=.25);
    const logp=Math.log2(3/8)+2*(2-j);
    const p=2**logp;
    // Compute log(p+(1-p) a²) - log p even when p underflows.
    const a=2*z.f/5;
    near(z.price,Math.log2(p+(1-p)*a*a)-logp);
    near(z.share,p/(p+(1-p)*a*a));
  }else{
    assert(!z.active);near(z.price,0);near(z.s,3/8);
  }
  totals.front++;
}
assert(flash(10,1024).price>2020);
for(let i=50;i<=200;i++)for(let k=0;k<=60;k++)for(const V of [.5,1,3,5]){
  const r=i/100, b=k/10, z=axes(r,b,V);
  const J=[r*z.h,z.h*r,r*r];
  const mean=J.reduce((a,b)=>a+b);
  const v=6/5*J.reduce((s,x)=>s+(x-mean/3)**2,0);
  near(z.M,mean*V);near(z.v,v);
  near(z.E,Math.sqrt((b*V+z.M)**2+V*V*v)-b*V);
  near(z.gap*V,z.E-z.M);
  if(i===100)near(z.E,z.M);
  else assert(z.E>z.M);
  totals.rates++;
}
for(let i=0;i<=240;i++){
  const R=i/10;
  const population=2*simpson(x=>1/(1+x*x)**2,0,R,2048);
  for(let j=0;j<=60;j++){
    const k=j/10,z=windowWork(R,k);
    near(z.c,population,2e-9);
    near(z.c+z.rem,Math.PI/2);
    near((z.density/(4*Math.PI)+k)**2-(k+1)**2,4/5);
    near(z.E,2*z.density*R);
    assert(z.rem>0&&z.E>=8*Math.PI*R);
    totals.window++;
  }
}
console.log('Network calculations',totals);
console.log('Samples',Object.values(totals).reduce((a,b)=>a+b),'comparisons',n);
console.log('NETWORK PANELS PASSED');
