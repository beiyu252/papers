// Six bilingual calibration panels. Run with Node.js, without a browser.
// Derive comparison values independently of the displayed formulas.
import {readFileSync} from 'node:fs';
import {runInNewContext} from 'node:vm';
import assert from 'node:assert/strict';

const html=readFileSync(new URL('calibration.html',import.meta.url),'utf8');
const src=html.match(/\/\* BEGIN NUMERIC \*\/([\s\S]+?)\/\* END NUMERIC \*\//);
assert(src);
const {clocks,channel,detector,balance,tilt,round,biax}=runInNewContext(
  src[1]+'\n;({clocks,channel,detector,balance,tilt,round,biax})',Object.create(null));
const totals={clocks:0,sites:0,detectors:0,balance:0,slices:0,expansion:0,shear:0};
let checks=0;
function near(x,y,tol=1e-10){
  assert(Number.isFinite(x)&&Number.isFinite(y)&&
    Math.abs(x-y)<=tol*Math.max(1,Math.abs(x),Math.abs(y)),[x,y,tol].join(' / '));
  checks++;
}
function simpson(f,a,b,n){
  let s=f(a)+f(b);
  for(let i=1;i<n;i++)s+=(i%2?4:2)*f(a+(b-a)*i/n);
  return s*(b-a)/(3*n);
}
function deriv(f,t){
  const h=1e-4;
  return (8*(f(t+h)-f(t-h))-f(t+2*h)+f(t-2*h))/(12*h);
}
const pi=Math.PI;
// Derive the invariant from the initial phase alone. Include coincidence.
for(let j=20;j<=500;j++){
  const k=j/100, d=(1-(1+k)/Math.sqrt(2*(1+k*k)))/2, p=1-d/2;
  for(let i=-80;i<=160;i++){
    const t=i/10,z=clocks(k,t);
    near(z.d,d);
    near(z.I,(1-p*p)/2);
    near(z.M,29*p+53*(1-p));
    near(z.M,53-24*Math.sqrt(1-2*z.I));
    near(z.gap,2*Math.abs(Math.atan((k-1)/(Math.exp(-t/2)+k*Math.exp(t/2)))));
    if(k===1)near(z.I,0);
    totals.clocks++;
  }
}
// Integrate the lapse directly. Test the parity restriction on all layers.
for(let n=0;n<=12;n++){
  for(let j=1;j<=Math.max(96,2**n+12);j++){
    const z=channel(n,j);
    if(j%2!==n%2||j<Math.max(2,2**n))near(z,0);
    else{
      const h=simpson(x=>Math.sqrt(1+x*x),j,j+1,128);
      const f=2**(n-1)/h, p=.375*4**(2-j), b=.16*f*f*(1-p);
      near(z,b/(p+b));
      assert(z>=0&&z<=1);
    }
    totals.sites++;
  }
}
// Sum the complement with an analytic tail, independently of the forward sum.
for(let i=100;i<=197;i++){
  const r=i/200;
  for(let m=0;m<=5;m++){
    const z=detector(m,r);
    let deficit=0;
    for(let l=z.l;l<=Math.max(128,z.l);l++)
      deficit+=(1-r)*r**(l-1)*(1-channel(z.n,2*l));
    near(z.c+deficit+z.mass,z.tail,5e-13);
    near(z.logTail,(z.l-1)*Math.log(r)/Math.LN10);
    assert(Number.isFinite(z.logC)&&z.logC<=z.logTail+1e-12);
    if(z.c>1e-299)near(Math.log10(z.c),z.logC);
    near(z.mobile,channel(z.n,2**z.n));
    assert(z.c>=0&&z.c<=(1+1e-12)*z.tail&&z.mass<=2e-27);
    totals.detectors++;
  }
}
// Integrate force from the end of the normal axis to the requested shear.
for(let i=0;i<=200;i++){
  const k=i/50;
  for(let j=0;j<=200;j++){
    const s=j/50,z=balance(k,s);
    near(z.k,k); near(z.r1,1+k);near(z.r2,1+k/2);
    for(const [x,y] of [z.a,z.b])near(x*x+y*y,1);
    near(z.W,1+simpson(u=>u/Math.sqrt((k+1)**2+u*u),0,s,512),1e-10);
    near(z.excess,Math.sqrt(1+s*s)-z.W);
    assert(z.excess>=-1e-12);
    totals.balance++;
  }
}
// The length factor is also checked by a binomial series for its mean.
for(let i=0;i<=2000;i++){
  const t=i/1000,z=tilt(t),s=t*pi,b=Math.sin(s)**2/4;
  let v=1,total=1;
  for(let m=1;m<=34;m++){v*=(m-1.5)/m*b*(2*m-1)/(2*m);total+=v;}
  near(z.ratio,total);near(z.W,8*pi*pi*3/Math.sqrt(5)*total);
  near(z.minimum,Math.sqrt(1-b));
  near(z.flux,simpson(x=>{
    const d=Math.sqrt(1-b*Math.cos(x)**2);
    return 4*pi*d*(1/d);
  },0,2*pi,120));
  assert(z.lo<=z.ratio+1e-13&&z.ratio<=z.hi+1e-13);
  if(i%1000!==0)assert(z.ratio<1);
  totals.slices++;
}
// Einstein equations from numerical derivatives of the two ruler functions.
for(let i=-100;i<=100;i++){
  const k=i/100;
  for(let j=-15;j<=100;j++){
    const t=j/100,z=round(k,t);
    near(z.H,deriv(x=>round(k,x).a,t)/z.a,2e-9);
    near(z.rho,3*z.H**2);
    near(z.p,-2*deriv(x=>round(k,x).H,t)-3*z.H**2,2e-8);
    near(z.power,-z.p*3*z.a**3*z.H);
    near(z.power,deriv(x=>round(k,x).E,t),1e-8);
    if(t===0){near(z.power,24*k);near(z.E,12);}
    totals.expansion++;
  }
}
for(let i=0;i<=90;i++){
  const l=i/90;
  for(let j=70;j<=150;j++){
    const u=j/100,z=biax(l,u),tau=u**3,V=z.a**2*z.c;
    const sample=t=>biax(l,Math.cbrt(t));
    const h=deriv(t=>sample(t).a,tau)/z.a, r=deriv(t=>sample(t).c,tau)/z.c;
    const p=[h*r,h*r,h*h], m=p.reduce((a,b)=>a+b,0);
    const v=1.2*p.reduce((a,b)=>a+(b-m/3)**2,0);
    near(z.M,V*m,1e-8);
    near(z.E,V*Math.sqrt(m*m+v),1e-8);
    near(z.dM,deriv(t=>sample(t).M,tau),5e-9);
    near(z.dE2,deriv(t=>sample(t).E**2,tau),5e-9);
    if(u===1){
      near(z.dM,4*(3*l-2)/27);
      near(z.dE2,32*(9*l-7)/405);
      near(z.E**2,112/135);
      near(z.M,8/9);
    }
    totals.shear++;
  }
}
console.log('Calibration calculations',totals);
console.log('Samples',Object.values(totals).reduce((a,b)=>a+b),'comparisons',checks);
console.log('CALIBRATION PANELS PASSED');
