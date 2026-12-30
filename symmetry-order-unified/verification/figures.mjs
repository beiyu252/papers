/** Rebuild the two vector figures using Node.js 20+ without packages.
 *  Run with --check to compare the generated SVGs with the published ones.
 *  All abscissas are unit fractions. Axis endpoints are continuous limits. */
import {readFileSync,writeFileSync,mkdirSync} from "node:fs";
import assert from "node:assert/strict";
const dir = new URL("../figures/",import.meta.url);
const check = process.argv.includes("--check");
if(!check) mkdirSync(dir,{recursive:true});
const navy="#122f46", teal="#00766c", amber="#b64b20", grid="#d3dfe2", muted="#425d70";
const fmt=n=>n.toFixed(2);
function density(p,t) {
  const a=1/p.length;
  return p.reduce((v,x)=>v+(x===0?a:(1-t)*(x-a)**2/(a+t*(x-a))),0);
}
function entropy(p) {
  return -p.reduce((v,x)=>v+(x>0?x*Math.log2(x):0),0);
}
const p=[1/6,1/6,2/3], q=[1/18,4/9,1/2], x=[1/9,1/9,7/9], y=[0,1/2,1/2];
const z=s=>Math.cos(Math.PI*s);
const orderBits=s=>entropy([(1+z(s))/2,(1-z(s))/2]);
const symGain=s=>z(s)**2/(4-z(s)**2);
function panel(x0,{title,a,b,fn,gn,range,ticks,xlabel,mark=false}) {
  const ox=x0+81, oy=86, w=520, h=254, px=s=>ox+s*w, py=v=>oy+h-v/range*h;
  const l=(x1,y1,x2,y2,stroke=grid,thick=1.4,d="")=>'<line x1="'+x1+'" y1="'+y1+'" x2="'+x2+'" y2="'+y2+'" stroke="'+stroke+'" stroke-width="'+thick+'" '+d+'/>';
  const txt=(s,X,Y,c=muted,anchor="middle",size=23,weight=400)=>'<text x="'+X+'" y="'+Y+'" fill="'+c+'" text-anchor="'+anchor+'" font-size="'+size+'" font-weight="'+weight+'">'+s+'</text>';
  let elements=[txt(title,ox-1,44,navy,"start",28,700)];
  for(const [i,key,color] of [[0,a,teal],[1,b,amber]]) {
    const X=ox+w-176+i*108;
    elements.push(l(X,36,X+44,36,color,5.2,i?'stroke-dasharray="12 6"':""));
    elements.push(txt(key,X+56,45,color,"start",25,700));
  }
  for(const [v,label] of ticks) {
    elements.push(l(ox,py(v),ox+w,py(v)),txt(label,ox-15,py(v)+8,muted,"end"));
  }
  for(const t of [0,0.25,0.5,0.75,1]) {
    if(t>0)elements.push(l(px(t),oy,px(t),oy+h,t===0.5?"#91a9b3":grid,1.4,'stroke-dasharray="5 5"'));
    elements.push(txt(String(t),px(t),oy+h+34));
  }
  elements.push(l(ox,oy,ox,oy+h,muted,1.8),l(ox,oy+h,ox+w,oy+h,muted,1.8));
  elements.push(txt(xlabel,ox+w/2,412,navy,"middle",25,700));
  for(const [f,color,dash] of [[fn,teal,""],[gn,amber,'stroke-dasharray="13 9"']]){
    const pts=Array.from({length:401},(_,j)=>{
      const t=j/400, v=f(t);
      assert(v>=-1e-13 && v<=range+1e-13);
      return fmt(px(t))+","+fmt(py(v));
    });
    elements.push('<polyline fill="none" stroke="'+color+'" stroke-width="5.3" stroke-linejoin="round" stroke-linecap="round" '+dash+' points="'+pts.join(" ")+'"/>');
    if(mark) elements.push('<circle cx="'+fmt(px(.5))+'" cy="'+fmt(py(f(.5)))+'" r="5.8" fill="'+color+'" stroke="white" stroke-width="2.4"/>');
  }
  return elements.join("\n");
}
function plot(name,description,left,right) {
  const s=['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1280 434" width="1280" height="434" role="img">',
    '<title>'+description+'</title>','<rect width="1280" height="434" fill="white"/>',
    '<g font-family="Arial, DejaVu Sans, sans-serif">',panel(0,left),panel(640,right),'</g>','</svg>',''].join("\n");
  const file=new URL(name+".svg",dir);
  if(check)assert.equal(s,readFileSync(file,"utf8"),name);
  else writeFileSync(file,s);
}
plot("exchange","Qubit rotation. Symmetry S (solid) and order O (dashed) at equal priors and in bits.",
  {title:"A    G(½)",a:"S",b:"O",fn:symGain,gn:s=>1/3-symGain(s),range:1/3,ticks:[[0,"0"],[1/6,"1/6"],[1/3,"1/3"]],xlabel:"θ / π"},
  {title:"B    E  (bit)",a:"S",b:"O",fn:s=>1-orderBits(s),gn:orderBits,range:1,ticks:[[0,"0"],[.5,"0.5"],[1,"1"]],xlabel:"θ / π"});
const common={range:1,ticks:[[0,"0"],[.5,"0.5"],[1,"1"]],xlabel:"t",mark:true};
plot("separation","Densities G(t)/t. Pair p,q has equal area. Pair x,y has equal midpoint value.",
  {...common,range:.5,ticks:[[0,"0"],[.25,"0.25"],[.5,"0.5"]],title:"A    G(t) / t",a:"p",b:"q",fn:t=>density(p,t),gn:t=>density(q,t)},
  {...common,title:"B    G(t) / t",a:"x",b:"y",fn:t=>density(x,t),gn:t=>density(y,t)});

// Numerical consistency checks complement the Lean proofs of the counterexamples.
function near(u,v,eps=1e-12){ assert(Math.abs(u-v)<eps, u+" vs "+v); }
near(Math.log2(3)-entropy(p),1/3);
near(entropy(p),entropy(q));
near(density(p,.5)/2,1/9);
near(density(q,.5)/2,13/105);
near(density(x,.5)/2,1/5);
near(density(y,.5)/2,1/5);
assert(entropy(y)>entropy(x));
assert(3n**6n*12n**12n===8n**8n*9n**9n && 9n**9n<2n**9n*7n**7n);
const sample=[1/2,1/3,1/6];
for(const [t,g,R] of [[1/3,4/105,107/35],[2/3,1/24,13/2]]) {
  const shift=(1-t)/(3*t);
  near(t*density(sample,t),g);
  near(sample.reduce((s,v)=>s+1/(v+shift),0),R);
  near((shift*R-1)*11/36+R/36,3*shift**2+2*shift-R*(shift**3+shift**2));
}
for(const spectrum of [sample,p,q,x,y,[1,0],[.5,.5],[1],[.1,.2,.3,.4]]) {
  const n=4000;
  let acc=0;
  for(let j=0;j<=n;j++) acc+=(j===0||j===n?1:j%2===1?4:2)*density(spectrum,j/n);
  near(acc/(3*n*Math.LN2),Math.log2(spectrum.length)-entropy(spectrum),1e-10);
}
// Independent regression checks for the endpoints and analytic identities.
// Use c = exp(2s) for (32). The transformed integrand is smooth at s=0.
const scale = (v,c) => v.reduce((t,x)=>t+x*x/(1+c*x*x),0);
const gain = (v,t) => {
  const a=1/v.length;
  return v.reduce((sum,x)=>sum+t*(1-t)*(x-a)**2/(t*x+(1-t)*a),0);
};
for(const v of [sample,p,q,x,y,[1,0],[.5,.5],[1],[.1,.2,.3,.4],[0,0,0,1]]) {
  const d=v.length, a=1/d, uniform=Array(d).fill(a);
  near(density(v,0),d*v.reduce((s,t)=>s+t*t,0)-1);
  near(density(v,1),v.filter(t=>t===0).length/d);
  for(const r of [...Array.from({length:d-1},(_,i)=>(i+1)/d),1]) {
    const mixed=v.map(x=>r*x+(1-r)*a);
    near(gain(mixed,.5),r/(2-r)*gain(v,r/2));
    if(r===1) continue;
    near(gain(v,r),r*density(v,r));
    const chi=v.reduce((s,x,i)=>s+(x-mixed[i])**2/mixed[i],0);
    near(chi,(1-r)*density(v,r));
    const second=v.reduce((s,x,i)=>s+(x-a)**2/mixed[i],0)/Math.LN2;
    near(gain(v,r),r*(1-r)*Math.LN2*second);
  }
  const N=16000,L=40,h=2*L/N;
  let val=0;
  for(let i=0;i<=N;i++) {
    const s=i*h-L, c=Math.exp(2*s);
    val+=(i===0||i===N?1:i%2===1?4:2)*(4*s*Math.exp(s))*(scale(v,c)-scale(uniform,c));
  }
  near(-val*h/(6*Math.PI*Math.LN2),Math.log2(d)-entropy(v),1e-10);
}
near(scale([.5,.5],1),2/5);
near(scale([.5,.5],0)/2,1/4);
const crossing = Math.acos(2/Math.sqrt(7))/Math.PI;
near(symGain(crossing),1/6);
assert(orderBits(crossing)>.5);
near(density(y,1),1/3);
console.log("PASS  two figures, exact integers, cubic example, endpoints, mixtures, chi-square, prior and scale integrals");
