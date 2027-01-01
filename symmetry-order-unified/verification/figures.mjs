/** Rebuild the ten vector figures using Node.js 20+ without packages.
 *  Run with --check to compare the generated SVGs with the published ones.
 *  Figure 5 depicts the path argument. Plot markers for Figure 4 and the curves of Figures 6–9 are numerical. Figure 10 samples the analytic bounds in Theorem 97. */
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
// Figures 3 and 4. All curves are calculated from the spectra, never fitted.
function line(x,y,u,v,c=grid,w=1.5,attr=""){
  return '<line x1="'+fmt(x)+'" y1="'+fmt(y)+'" x2="'+fmt(u)+'" y2="'+fmt(v)+'" stroke="'+c+'" stroke-width="'+w+'" '+attr+'/>';
}
function label(s,x,y,c=muted,size=23,anchor="middle",w=400) {
  return '<text x="'+fmt(x)+'" y="'+fmt(y)+'" fill="'+c+'" font-size="'+size+'" text-anchor="'+anchor+'" font-weight="'+w+'">'+s+'</text>';
}
function dot(x,y,c=teal,r=6.5) {
  return '<circle cx="'+fmt(x)+'" cy="'+fmt(y)+'" r="'+r+'" fill="'+c+'" stroke="white" stroke-width="2.5"/>';
}
function axes(x0,title,unit,xmax,ymin,ymax,xTicks,yTicks) {
  const l=x0+98,w=506,t=72,h=274, X=s=>l+w*s/xmax, Y=v=>t+h*(ymax-v)/(ymax-ymin);
  let parts=[label(title,l-2,39,navy,28,"start",700),label(unit,l+w,39,muted,23,"end")];
  for(const [val,txt] of yTicks) parts.push(line(l,Y(val),l+w,Y(val)),label(txt,l-11,Y(val)+8,muted,23,"end"));
  for(const [val,txt] of xTicks) parts.push(line(X(val),t,X(val),t+h),label(txt,X(val),t+h+34));
  parts.push(line(l,t,l,t+h,muted,2),line(l,Y(0),l+w,Y(0),muted,2.2));
  return {l,w,t,h,X,Y,parts};
}
function emitPair(name,description,fn){
  const s=['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1280 400" width="1280" height="400" role="img">',
  '<title>'+description+'</title>','<rect width="1280" height="400" fill="white"/>',
  '<g font-family="Arial, DejaVu Sans, sans-serif">',fn(0),fn(1),'</g>','</svg>',''].join("\n");
  const file=new URL(name+".svg",dir);
  if(check)assert.equal(s,readFileSync(file,"utf8"),name);
  else writeFileSync(file,s);
}
const hinge=(a,t)=>a.reduce((s,b)=>s+Math.max(b-t,0),0);
const phiG=v=>(v-1/3)**2/(2*(v+1/3)),phiE=v=>v===0?0:v*Math.log(v);
const part=(f,a,b)=>(f(b)-f(a))/(b-a);
emitPair("gaps","Signed positive-part gaps on the common spectral grids in equations (37) and (38).",i=>{
  const [a,b]=i?[x,y]:[p,q],knots=[...new Set([0,...a,...b,1])].sort((u,v)=>u-v);
  const gap=t=>hinge(a,t)-hinge(b,t);
  const {X,Y,parts}=axes(640*i,i?"B    D (x, y)":"A    D (p, q)","threshold",1,-.145,.31,
     [[0,"0"],[.25,"1/4"],[.5,"1/2"],[.75,"3/4"],[1,"1"]],
     [[-1/9,"−1/9"],[0,"0"],[1/6,"1/6"],[5/18,"5/18"]]);
  const pts=knots.map(t=>[t,gap(t)]);
  for(let j=1;j<pts.length;j++){
    const [a,A]=pts[j-1],[b,B]=pts[j];let edges=[[a,A],[b,B]];
    if(A*B < -1e-18)edges.splice(1,0,[a-(b-a)*A/(B-A),0]);
    for(let k=1;k<edges.length;k++){
      const [m,M]=edges[k-1],[n,N]=edges[k],col=M+N<-1e-10?amber:teal;
      parts.push('<polygon points="'+[[X(m),Y(0)],[X(m),Y(M)],[X(n),Y(N)],[X(n),Y(0)]].map(p=>p.map(fmt).join(",")).join(" ")+'" fill="'+col+'" fill-opacity="0.10"/>',line(X(m),Y(M),X(n),Y(N),col,5));
    }
  }
  for(const [t,k] of pts)parts.push(dot(X(t),Y(k),k< -1e-10?amber:(k>1e-10?teal:navy)));
  for(const fun of [phiG,phiE]){
    let delta=0;
    for(let j=1;j<knots.length-1;j++){
      const [a,v,b]=knots.slice(j-1,j+2),w=part(fun,v,b)-part(fun,a,v);
      assert(w>0);delta+=w*gap(v);
      if(i&&fun===phiG)near(w,[.9,.36,.09][j-1]);
    }
    const sum=a=>a.reduce((v,x)=>v+fun(x),0);
    near(delta,sum(a)-sum(b));
    if(!i&&fun===phiG)near(delta,-4/315);
    if((!i&&fun===phiE)||(i&&fun===phiG))near(delta,0);
  }
  return parts.join("\n");
});
const arc=t=>{
  const root=Math.sqrt(t*(27*t*t-66*t+35)/(27*t+4));
  return [t,(1-t-root)/2,(1-t+root)/2];
};
const offsetE=t=>arc(t).reduce((v,k)=>v+(k===0?0:k*Math.log2(2*k)),0);
const delta=2**(-21),mid=offsetE(delta)/2;
assert(mid<0&&offsetE(1/9)>0);
function bracket(l,h){
  let f=x=>offsetE(x)-mid;
  assert(f(l)*f(h)<0);
  for(let i=0;i<70;i++){
    const m=(l+h)/2;
    if(f(l)*f(m)<=0) h=m;else l=m;
  }
  const v=(l+h)/2; near(f(v),0,1e-13);return v;
}
const hits=[bracket(0,delta),bracket(delta,1/9)];
assert(hits[0]>0&&hits[0]<delta&&hits[1]>delta&&hits[1]<1/9);
for(let i=0;i<=1024;i++) {
  const t=i/(9*1024),p=arc(t);
  near(p.reduce((s,x)=>s+x,0),1);
  assert(p.every(x=>x>=t-1e-13));
  near(gain(p,.5),.2);
}
emitPair("doublet","Entropy deficit difference in bits at gain 1/5, over the whole arc and magnified near zero.",i=>{
  const {X,Y,parts,l,w}=i?
    axes(640,"B    10⁶ ΔE   (bit)","x / δ",1,-8,0,[[0,"0"],[.25,"0.25"],[.5,"0.5"],[.75,"0.75"],[1,"1"]],[[-8,"−8"],[-6,"−6"],[-4,"−4"],[-2,"−2"],[0,"0"]]):
    axes(0,"A    ΔE   (bit)","x",1/9,-.013,.015,[[0,"0"],[1/36,"1/36"],[1/18,"1/18"],[1/12,"1/12"],[1/9,"1/9"]],[[-.01,"−0.01"],[0,"0"],[.01,"0.01"]]);
  const h=i?delta:1,n=i?1:1/9,c=i?1e6:1;
  parts.push(line(l,Y(mid*c),l+w,Y(mid*c),amber,3,'stroke-dasharray="10 7"'));
  const data=Array.from({length:321},(_,j)=>n*(j/320)**1.6);
  parts.push('<polyline fill="none" stroke="'+teal+'" stroke-width="5.3" stroke-linecap="round" stroke-linejoin="round" points="'+data.map(t=>fmt(X(t))+","+fmt(Y(offsetE(t*h)*c))).join(" ")+'"/>');
  const xx=X(hits[1-i]/h),yy=Y(mid*c);
  parts.push(dot(xx,yy,amber,9),label(i?"x₁":"x₂",xx+(i?24:22),yy-20,amber,25,"start",700));
  return parts.join("\n");
});

// Figure 5. Two lifts with equal exponential values and the translated return.
// Straight arrows encode the chain relation, with no assertion on path geometry.
function arrow(x,y,u,v,color,pattern=""){
  const hyp=Math.hypot(v-y,u-x),a=(u-x)/hyp,b=(v-y)/hyp;
  const tip=[u-12*a,v-12*b],back=[tip[0]-19*a,tip[1]-19*b];
  const pts=[tip,[back[0]-8*b,back[1]+8*a],[back[0]+8*b,back[1]-8*a]];
  return line(x+11*a,y+11*b,back[0],back[1],color,4.3,pattern)+
    '<polygon points="'+pts.map(p=>p.map(fmt).join(",")).join(" ")+'" fill="'+color+'"/>';
}
function liftedDiagram(){
 const parts=['<svg xmlns="http://www.w3.org/2000/svg" width="1280" height="318" viewBox="0 0 1280 318" role="img">',
  '<title>Two logarithmic lifts and the return formed by translation and reversal.</title>',
  '<rect width="1280" height="318" fill="#f8fbfb"/>','<g font-family="Arial, DejaVu Sans, sans-serif">',
  label("A",30,43,navy,31,"start",700),label("B",674,43,navy,31,"start",700),line(638,14,638,304,grid,2.4),
  arrow(132,158,433,62,teal),arrow(132,158,433,254,amber),
  arrow(433,254,433,62,muted,'stroke-dasharray="10 7"'),
  dot(132,158,navy,10),dot(433,62,teal,10),dot(433,254,amber,10),
  label("(z₀, ℓ⁰)",123,208,navy,34),label("(z, ℓ)",461,73,teal,34,"start"),
  label("(z, m)",461,265,amber,34,"start"),label("+ τn",455,169,muted,32,"start"),
  label("γ₁",271,83,teal,33),label("γ₂",271,259,amber,33),
  arrow(783,254,1090,158,teal),arrow(1090,158,783,62,amber),
  arrow(783,254,783,62,muted,'stroke-dasharray="10 7"'),
  dot(783,254,navy,10),dot(1090,158,teal,10),dot(783,62,amber,10),
  label("(z₀, ℓ⁰)",792,301,navy,34),label("(z, ℓ)",1113,169,teal,34,"start"),
  label("(z₀, ℓ⁰ + τn)",847,36,amber,32),label("+ τn",763,169,muted,32,"end"),
  label("γ₁",947,256,teal,33),label("(γ₂ + τn)⁻¹",1031,94,amber,32),
  '</g>','</svg>',''];
 const file=new URL("returns.svg",dir),svg=parts.join("\n");
 if(check)assert.equal(svg,readFileSync(file,"utf8"),"returns");
 else writeFileSync(file,svg);
}
liftedDiagram();

// Figure 6. Jacobi rotations on the real symmetric matrix in (59).
const orbitSpectrum = u=>{
 const a=Math.sqrt(35)*Math.cos(Math.PI*u), b=Math.sqrt(14)*Math.sin(Math.PI*u)
 const m=[[7,a,b],[a,9,0],[b,0,2]]
 for(let step=0;step<40;step++){
  let [p,q]=[[0,1],[0,2],[1,2]].sort(([i,j],[k,l])=>Math.abs(m[k][l])-Math.abs(m[i][j]))[0]
  let s=m[p][q];if(Math.abs(s)<1e-15)break
  let z=(m[q][q]-m[p][p])/(2*s),t=(z<0?-1:1)/(Math.abs(z)+Math.hypot(1,z)),c=1/Math.hypot(1,t),d=c*t
  const j=3-p-q,lo=m[p][j],hi=m[q][j]
  m[p][j]=m[j][p]=c*lo-d*hi
  m[q][j]=m[j][q]=d*lo+c*hi
  m[q][q]+=t*s;m[p][p]-=t*s;m[p][q]=m[q][p]=0
 }
 return m.map((r,i)=>Math.abs(r[i])<1e-13?0:r[i]/18).sort((a,b)=>a-b)
};
const plotTimes=Array.from({length:513},(_,j)=>j/256);
const orbitData=plotTimes.map(t=>{
 const s=orbitSpectrum(t),c=Math.cos(Math.PI*t),h=Math.sin(Math.PI*t);
 assert(s.every(u=>u>=0));
 near(s.reduce((x,y)=>x+y,0),1);
 for(const b of [0,1/3,1,2]){
   const det=p=>p.reduce((v,u)=>v*(b+u),1);
   near(det(s),c*c*det(x)+h*h*det(y),1e-11);
 }
 const G=gain(s,0.5),E=Math.log2(3)-entropy(s);
 near(G,1/5);
 assert(.57<E&&E<.60);
 return {t,G,E};
});
for(let j=0;j<257;j++) near(orbitData[j].E,orbitData[j+256].E);
near(orbitData[0].E,Math.log2(3)-entropy(x));
near(orbitData[128].E,Math.log2(3)-entropy(y));
assert(orbitData[0].E>orbitData[128].E);
emitPair("orbit","Constant gain G and varying entropy deficit E on the periodic orbit in equation (59).",i=>{
  const ticks=[[0,"0"],[.5,"1/2"],[1,"1"],[1.5,"3/2"],[2,"2"]];
  const {X,Y,parts}=i?
    axes(640,"B    E   (bit)","s / π",2,.57,.60,ticks,[[.57,"0.57"],[.58,"0.58"],[.59,"0.59"],[.60,"0.60"]]):
    axes(0,"A    G","s / π",2,.17,.23,ticks,[[.17,"0.17"],[.19,"0.19"],[.21,"0.21"],[.23,"0.23"]]);
  // The horizontal axis is the lower endpoint of the plotted range.
  parts.pop();
  parts.push(line(X(0),Y(i ? .57 : .17),X(2),Y(i ? .57 : .17),muted,2.2));
  if(!i)parts.push(label("1/5",X(1),Y(.2)-22,teal,27,"middle",700));
  const col=i?amber:teal,coord=d=>i?d.E:d.G;
  parts.push('<polyline fill="none" stroke="'+col+'" stroke-width="5.1" stroke-linecap="round" stroke-linejoin="round" points="'+orbitData.map(d=>fmt(X(d.t))+","+fmt(Y(coord(d)))).join(" ")+'"/>');
  for(const j of [0,128,256,384,512]){
    const d=orbitData[j];parts.push(dot(X(d.t),Y(coord(d)),col,8.4));
  }
  return parts.join("\n");
});

// Figure 7. Draw the algebraic eigenvalue labels on both sides but evaluate
// the physical entropy only when both entries of diag(t,1-t) are nonnegative.
const stateLine = t => [t,1-t];
const timeLine=Array.from({length:385},(_,j)=>j/256-.25);
for(const t of timeLine){
  const z=stateLine(t);
  near(z[0]+z[1],1);
  assert.equal(Math.min(...z)>=0,0<=t && t<=1);
  if(0<=t && t<=1) near(entropy(z),entropy(stateLine(1-t)));
}
near(entropy(stateLine(0)),0);
near(entropy(stateLine(1)),0);
near(entropy(stateLine(.5)),1);
const curvePath=(items,X,Y,fn,c) => '<polyline fill="none" stroke="'+c+'" stroke-width="5.1" stroke-linecap="round" stroke-linejoin="round" points="'+items.map(d=>fmt(X(d))+","+fmt(Y(fn(d)))).join(" ")+'"/>';
emitPair("lifetime","A diagonal solution crosses the state boundary. Its entropy is defined on the closed interval only.",i=>{
  const {X,Y,parts,t,h}=axes(i*640,i?"B    S   (bit)":"A    λ","t",1.5,
    i?0:-.25,i?1.1:1.25,[[0,"−¼"],[.25,"0"],[.75,"½"],[1.25,"1"],[1.5,"1¼"]],
    i?[[0,"0"],[.5,"0.5"],[1,"1"]]:[[-.25,"−¼"],[0,"0"],[.5,"½"],[1,"1"],[1.25,"1¼"]]);
  const T=s=>X(s+.25);
  parts.unshift('<rect x="'+fmt(T(0))+'" y="'+t+'" width="'+fmt(T(1)-T(0))+'" height="'+h+'" fill="#e9f5f2"/>');
  if(!i){
    for(const [f,c] of [[s=>s,teal],[s=>1-s,amber]]){
      for (const [a,b] of [[-.25,0],[1,1.25]])parts.push(line(T(a),Y(f(a)),T(b),Y(f(b)),c,4.4,'stroke-dasharray="9 6"'));
      parts.push(line(T(0),Y(f(0)),T(1),Y(f(1)),c,5.1),dot(T(0),Y(f(0)),c,8),dot(T(1),Y(f(1)),c,8));
    }
    parts.push(label("1 − t",T(.21),Y(.99),amber,25,"middle",700),label("t",T(.8),Y(.99),teal,26,"middle",700));
  } else {
    const points=timeLine.filter(s=>0<=s && s<=1);
    parts.push(curvePath(points,T,Y,s=>entropy(stateLine(s)),navy));
    for(const s of [0,.5,1])parts.push(dot(T(s),Y(entropy(stateLine(s))),navy,8.3));
  }
  return parts.join("\n");
});
// Figure 8. Two sampled phases, p(z)=(z^2-1)^2 and normalization 5.
// Evaluate p and the derivative on the clock, then sum all twelve squared eigenvalues.
const pairTimes=Array.from({length:513},(_,j)=>j/256);
const eigenPairs=a=>[a,1,1,1,1,1].flatMap(b=>[(2+b)/24,(2-b)/24]);
const purity12=a=>eigenPairs(a).reduce((s,e)=>s+e*e,0);
const clockLevel=s=>{
  const t=Math.PI*s;
  const re=(Math.cos(4*t)-2*Math.cos(2*t)+1)/5;
  const im=(Math.sin(4*t)-2*Math.sin(2*t))/5;
  const a=Math.hypot(re,im);
  near(a,.8*Math.sin(t)**2);
  near(450*(purity12(a)-purity12(0)),Math.sin(t)**4);
  assert(eigenPairs(a).every(e=>e>0));
  near(eigenPairs(a).reduce((x,y)=>x+y,0),1);
  if(Number.isInteger(s)){
    near(a,0);
    near(4/5*Math.hypot(Math.cos(4*t)-Math.cos(2*t),Math.sin(4*t)-Math.sin(2*t)),0);
  }
  return a;
};
emitPair("samples","Agreement of matrices and velocities at multiples of pi despite a strictly positive purity gap in between.",i=>{
  const {X,Y,parts}=axes(640*i,i?"B    450 Δ":"A    |g|","t / π",2,0,i?1.05:.85,
    [[0,"0"],[.5,"½"],[1,"1"],[1.5,"1½"],[2,"2"]],
    i?[[0,"0"],[.5,"0.5"],[1,"1"]]:[[0,"0"],[.4,"0.4"],[.8,"0.8"]]);
  const c=i?amber:teal, read=s=>i?450*(purity12(clockLevel(s))-purity12(0)):clockLevel(s);
  parts.push(curvePath(pairTimes,X,Y,read,c));
  for(const s of [0,1,2])parts.push(dot(X(s),Y(0),navy,9.5));
  for(const s of [.5,1.5])parts.push(dot(X(s),Y(read(s)),c,8));
  return parts.join("\n");
});
// §35.13. Use the same scale on both plane axes. Independent perturbations
// of the sample times are proved in Lean. This plot shows the base orbit.
const qubitSamples=[0,.5,1,2];
function qubit(s) {
  const t=Math.PI*s, x=4*Math.cos(t), y=3+2*Math.sin(t);
  const r2=x*x+y*y, a=.5+Math.sqrt(r2)/20;
  near(r2,25+12*Math.sin(t)-12*Math.sin(t)**2);
  assert(a>0.5 && a<1 && r2<=28+1e-12);
  return {x,y,r2,a,e:1-entropy([a,1-a])};
}
for(const s of qubitSamples) near(qubit(s).a,.75);
near(qubit(1.5).a,.55);
near(qubit(1/6).r2,28);
const qc=1-entropy([.75,.25]);
assert(qubit(1/6).e>qc && qubit(1.5).e<qc);
emitPair("ellipse","Four observations on the entropy level of a two-level orbit. The first and last sample coincide on the plane.",i=>{
  if(i===0){
    const X=x=>299+30*x,Y=y=>219-30*y;
    let a=[label("A    (x, y)",96,39,navy,28,"start",700),label("r = 5",544,39,amber,23,"end")];
    // Keep the upper semicircle in view together with the entire ellipse.
    for(const x of [-5,0,5]) a.push(line(X(x),Y(-2),X(x),Y(5.4),x===0?muted:grid,x===0?2:1.5),label(x,X(x),Y(-2)-0+33));
    for(const y of [0,3,5]) a.push(line(X(-5.4),Y(y),X(5.4),Y(y),y===0?muted:grid,y===0?2:1.5),label(y,X(-5.4)-14,Y(y)+8,muted,23,"end"));
    a.push('<path d="M '+X(-5)+' '+Y(0)+' A 150 150 0 0 1 '+X(5)+' '+Y(0)+'" fill="none" stroke="'+amber+'" stroke-width="4" stroke-dasharray="10 6"/>');
    a.push('<ellipse cx="'+X(0)+'" cy="'+Y(3)+'" rx="120" ry="60" fill="none" stroke="'+teal+'" stroke-width="5.1"/>');
    for (let s of qubitSamples.slice(0,3)) {const w=qubit(s);a.push(dot(X(w.x),Y(w.y),navy,9.5));}
    a.push(label("0, 2π",X(4)+50,Y(3)-19,navy,22,"start"),label("π",X(-4)-53,Y(3)-20,navy,22,"end"),label("π/2",X(0)+10,Y(5)+35,navy,22,"start"));
    a.push(label("x",X(5.4)+18,Y(0)+8,muted,21,"start"),label("y",X(0)-18,Y(5.35)-6,muted,21,"end"));
    a.push(label("0 ≤ t ≤ 2π",X(0),377,muted,23));
    return a.join("\n");
  }
  const {X,Y,parts}=axes(640,"B    E  (bits)","t / π",2,0,.23,[[0,"0"],[.5,"½"],[1,"1"],[1.5,"1½"],[2,"2"]],[[0,"0"],[.1,"0.1"],[.2,"0.2"]]);
  parts.push(line(X(0),Y(qc),X(2),Y(qc),amber,4,'stroke-dasharray="10 6"'));
  parts.push(curvePath(pairTimes,X,Y,s=>qubit(s).e,teal));
  for(const s of qubitSamples) parts.push(dot(X(s),Y(qc),navy,9.5));
  parts.push(dot(X(1.5),Y(qubit(1.5).e),teal,8));
  return parts.join("\n");
});
{
const ink='#152f42',teal='#006c63',orange='#af5027',gray='#627583',x=t=>95+540*t,y=a=>347-596*a,r=t=>Math.round(t*1000)/1000
let s=['<svg width="930" height="414" viewBox="0 0 930 414" xmlns="http://www.w3.org/2000/svg" role="img" aria-labelledby="title desc">','<title id="title">G(s) / s</title>','<desc id="desc">For zero less than s less than one, the prior integrand lies between (1-s)/(4e) and 1/(3+s). A dashed line denotes the weaker upper bound 1/(2(1+s)).</desc>','<rect width="930" height="414" fill="white"/>']
const line=(a,b,c,d,color,w=1.25)=>s.push('<path d="M '+r(a)+' '+r(b)+' L '+r(c)+' '+r(d)+'" stroke="'+color+'" stroke-width="'+w+'"/>')
const label=(a,b,word,size=23,col=ink,align='middle',bold=false)=>s.push('<text x="'+r(a)+'" y="'+r(b)+'" fill="'+col+'" font-family="Arial" font-weight="'+(bold?700:400)+'" font-size="'+size+'" text-anchor="'+align+'">'+word+'</text>')
const curve=(fn,color,dash=false)=>{let z=points(fn);s.push('<path d="M '+z.join(' L ')+'" fill="none" stroke="'+color+'" stroke-width="4.5" '+(dash?'stroke-dasharray="10 7" ':'')+'/>');for(let t of [0,1])s.push('<circle cx="'+x(t)+'" cy="'+r(y(fn(t)))+'" r="5.3" fill="white" stroke="'+color+'" stroke-width="3"/>')}
const lo=t=>(1-t)/(4*Math.E),hi=t=>1/(3+t),old=t=>1/(2*(1+t)),points=fn=>Array.from({length:241},(_,j)=>r(x(j/240))+' '+r(y(fn(j/240))))
s.push('<path d="M '+points(lo).concat(points(hi).reverse()).join(' L ')+' Z" fill="#e2f3ef"/>')
for(let i=0;i<=5;i++){let a=i/10,b=i/5;line(x(0),y(a),x(1),y(a),'#cad9dc');label(72,y(a)+8,a?a.toFixed(1):'0',22,gray,'end');line(x(b),y(0),x(b),y(.5),'#d9e2e4');label(x(b),y(0)+34,b,22,gray)}
line(x(0),y(0),x(1),y(0),ink,2);line(x(0),y(0),x(0),y(.5),ink,2)
label(93,30,'G(s) / s',24,ink,'start',true);label(664,357,'s',25,ink,'start',true)
curve(old,gray,true);curve(hi,teal);curve(lo,orange);
line(x(.48),y(old(.48))-3,660,94,gray,1.7);line(660,94,680,94,gray,1.7);label(696,102,'1 / (2(1 + s))',26,gray,'start')
line(x(.73),y(hi(.73))+3,660,215,teal,1.7);line(660,215,680,215,teal,1.7);label(696,223,'1 / (3 + s)',26,teal,'start',true)
line(x(.68),y(lo(.68))-3,660,296,orange,1.7);line(660,296,680,296,orange,1.7);label(696,304,'(1 − s) / (4e)',26,orange,'start',true)
label(x(.44),y(.168)+8,'G(s) / s',27,teal,'middle',true)
s.push('</svg>')
const file=new URL("bounds.svg",dir), svg=s.join("\n")+"\n";
if(check)assert.equal(svg,readFileSync(file,"utf8"),"bounds");
else writeFileSync(file,svg);
for(let j=1;j<240;++j){let t=j/240;assert(0<lo(t)&&lo(t)<hi(t)&&hi(t)<old(t))}
assert(Math.abs(1/(8*Math.E*Math.LN2)-0.06634223067788038)<1e-15)
assert(Math.abs(Math.log2(4/3)-0.41503749927884376)<1e-15)
}
console.log("PASS  ten figures, cosmological bounds, spectral weights, doublet, exact integers, cubic example, endpoints, mixtures, chi-square, prior and scale integrals, 513 orbit samples, 385 interval samples, 513 clock samples, 513 qubit phases and four exact sample radii");
