/** Verify the release with Node.js 20+, using only built-in modules.
 *  Checks archived files and links. For proof checking run formal/Audit.lean. */
import assert from "node:assert/strict";
import {createHash} from "node:crypto";
import {readFileSync} from "node:fs";
import path from "node:path";
const base = new URL("../",import.meta.url);
const bytes = f => readFileSync(new URL(f,base));
const memo = new Map();
const text = f => {
  if(!memo.has(f)) memo.set(f,bytes(f).toString("utf8"));
  return memo.get(f);
};
const entries = new Set();
for (const line of text("SHA256SUMS").trimEnd().split("\n")) {
  const item = /^([0-9a-f]{64})  ([A-Za-z0-9_./-]+)$/.exec(line);
  assert(item,"invalid manifest line");
  const [,expected,name] = item;
  assert(!name.startsWith("/") && !name.includes("..") && !entries.has(name), name);
  assert.equal(createHash("sha256").update(bytes(name)).digest("hex"),expected,name);
  entries.add(name);
}
assert.equal(entries.size,449,"incomplete release manifest");
for(const f of [...entries]) {
  if(f.endsWith(".pdf"))continue;
  const src = text(f);
  assert(!src.includes("\r") && !src.includes("\uFFFD") && !src.startsWith("\uFEFF"), f);
}
console.log("PASS  SHA-256  "+entries.size+" files");
const sampleFile = "verification/OneSidedCheck.lean";
assert(entries.has(sampleFile));
const example = text(sampleFile);
assert(example.includes("import Unified.PaperWindow"));
assert(example.includes("apply Paper.T39_bounded d inc"));
assert(example.includes("theorem sample (lt : a < b)"));
assert(example.includes("∀ n, State (A (time a b n))"));
assert(example.includes("#print axioms sample"));
const lesson=text("verification/CriticalCheck.lean");
assert(lesson.includes("import Unified.PaperCritical"));
for(const name of ["bounded","rigid_iff_many","five","four","ten"]) {
  assert(lesson.includes("theorem "+name+" "));
  assert(lesson.includes("#print axioms "+name));
}
for(const t of ["Paper.T68","Paper.T70_extension","Paper.T69_minimum","StrictMono t","Incidence.Adequate (Fin 3) m} 10"])assert(lesson.includes(t));
assert(!/\b(sorry|admit|axiom|native_decide|sorryAx)\b/.test(lesson));
const shifted=text("verification/critical.py");
assert(shifted.includes("J = [differences(h, box) for h in hits]"));
assert(shifted.includes("assert rho < 1 and eta+rho*r < r"));
assert(shifted.includes("assert upper < 49"));
assert(shifted.includes("assert 0 < trough.lo <= trough.hi < 2"));
assert(!/\b(sorry|admit|axiom|native_decide)\b/.test(example));
const formal = "verification/formal/";
const audit = text(formal+"Audit.lean"), replay = text("verification/REPLAY.txt");
const roots = [...audit.split("private def roots")[1].split("def main")[0]
  .matchAll(/^\s*\x60([\w.]+)[,\]]$/gm)].map(m=>m[1]);
assert.equal(roots.length,1719);
assert.equal(new Set(roots).size,1719);
assert.equal(roots.filter(n=>n.startsWith("Unified.")).length,1654);
assert.deepEqual([...replay.matchAll(/^checked (.+)$/gm)].map(m=>m[1]),roots);
assert(replay.includes("axioms #[Classical.choice, Quot.sound, propext]"));
assert(replay.trim().endsWith("PASS   modules 404   kernel declarations 4663   roots 1719"));
// Compare the lists printed by Lean with its proof-dependency tests.
// This checks the archived evidence. Running Audit.lean rechecks the terms.
const routeRE = /^  checkRoute constants \x60([\w.]+)\n    #\[([^\]\n]*)\]\n    #\[([^\]\n]*)\]/gm;
const routes = [...audit.matchAll(routeRE)].map(m => {
  const names = s => s.split(", ").map(x=>{assert(x.startsWith("\x60"),x);return x.slice(1)});
  return [m[1],names(m[2]),names(m[3])];
});
const expectRoutes = Array.from({length:11},(_,i)=>"Unified.Paper.T"+(28+i));
expectRoutes.splice(5,0,"Unified.Phases.loop_rigidity");
expectRoutes.push("Unified.Paper.T28_source","Unified.Paper.T28_compact");
expectRoutes.push(..."Paper.T39 Paper.T39_samples Paper.T39_bounded Paper.T40 Paper.T40_local Paper.T41 Paper.T42 Paper.T43 Paper.T43_linear Paper.T44 Paper.T45 Paper.T46 Paper.T47 Paper.T48 Paper.T48_family Paper.T49 Paper.T50 Paper.T51 Paper.T52 Paper.T53 Paper.T54 Paper.T55 Paper.T55_refined Paper.T56 Paper.T57 Paper.T58 Paper.T59 Paper.T60 Window.analytic_only ShortExamples.finite_lifetime ShortExamples.strict Paper.T61 Paper.T61_sequence Paper.T62 Paper.T63 Paper.T64 Paper.T64_hidden Paper.T64_profile Paper.T65 Paper.T65_pair Paper.T66 Paper.T67 Paper.T67_positive Paper.T67_power Contact.profile Window.compact_samples".split(" ").map(n=>"Unified."+n));
expectRoutes.push(..."Paper.T68 Paper.T69 Paper.T69_minimum Paper.T70 Paper.T70_one Paper.T70_extension Paper.T70_states Paper.T70_state_one SharpSamples.bad_open SharpSamples.sharp_volume".split(" ").map(n=>"Unified."+n));
assert.deepEqual(routes.map(r=>r[0]),expectRoutes);
for(const [n,has,avoids] of routes) {
  assert(roots.includes(n));
  assert.equal(new Set([...has,...avoids]).size,has.length+avoids.length);
  for(const d of [...has,...avoids]) assert(roots.includes(d),d);
}
const routeLines=routes.map(([n,has,avoids])=>
  "route "+n+"   includes #["+has.join(", ")+"]   excludes #["+avoids.join(", ")+"]");
assert.deepEqual(replay.split("\n").filter(l=>l.startsWith("route ")),routeLines);
const total=(i)=>routes.reduce((acc,r)=>acc+r[i].length,0);
assert.equal(total(1),507);
assert.equal(total(2),111);
assert(routes[0][1].includes("Unified.Monodromy.order_zero"));
assert(routes[0][1].includes("Unified.Monodromy.infinite_center"));
assert(routes[0][2].includes("Unified.Germs.rigidity"));
assert(routes[8][1].includes("Unified.Splitting.log_obstruction"));
for(const r of routes.slice(12,14)){
  assert(r[1].includes("Unified.Paper.full_trace_iff"));
  assert(r[1].includes("Unified.Paper.velocity_hermitian"));
  assert(r[1].includes("Unified.Phases.monodromy_rigidity"));
}
assert(routes[12][1].includes("Unified.hermitian_pair_real"));
for(const m of ["compact_average","supported_of_moments","relative_uniform","relative_finite"]){
  assert(routes[13][1].includes("Unified."+m),m);
}
const dependency = n => routes.find(([root])=>root==="Unified."+n);
for (const dep of ["Contact.profile","Contact.vanished","Paper.T28"]) {
  assert(dependency("Paper.T39")[1].includes("Unified."+dep),dep);
}
assert(dependency("Contact.profile")[2].includes("Unified.Paper.T28"));
assert(dependency("Paper.T55_refined")[1].includes("Unified.Incidence.gauge_onto"));
assert(dependency("Paper.T57")[1].includes("Unified.Lower.invisible"));
assert(dependency("Paper.T65")[1].includes("Unified.Nearby.obstruction"));
assert(dependency("Paper.T65")[1].includes("Unified.Nearby.negative"));
for(const dep of ["full_frame","local_log","tilted","separate","vary","rows_separate","fit_window","Failure.window"]){
  assert(dependency("Paper.T68")[1].includes("Unified.SharpSamples."+dep),dep);
}
assert(dependency("Paper.T68")[2].includes("Unified.Incidence.fixed_generic"));
assert(dependency("Paper.T69")[1].includes("Unified.SharpSamples.critical_windows"));
assert(dependency("Paper.T69")[1].includes("Unified.Incidence.fixed_generic"));
assert(dependency("Paper.T70_states")[1].includes("Unified.Paper.T70_extension"));
assert(dependency("Paper.T70_state_one")[2].includes("Unified.Incidence.fixed_generic"));
console.log("PASS  70 proof dependency tests in Audit.lean match the recorded inclusions and exclusions");
const chainLinks=new Map();
const modules = [...replay.matchAll(/^module (\S+) +declarations /gm)].map(m=>m[1]);
assert.equal(modules.length,404);
assert.equal(new Set(modules).size,404);
assert.equal(modules.filter(n=>n.startsWith("Unified.")).length,351);
assert(modules.includes("Unified"));
const manifest=JSON.parse(text(formal+"lake-manifest.json"));
assert.equal(manifest.packages.length,9);
for (const pkg of manifest.packages)assert(pkg.type==="git" && /^[0-9a-f]{40}$/.test(pkg.rev),pkg.name);
assert.equal(manifest.packages.find(m=>m.name==="mathlib")?.rev,"f897ebcf72cd16f89ab4577d0c826cd14afaafc7");
assert.equal(text(formal+"lean-toolchain").trim(),"leanprover/lean4:v4.24.0");
assert(text(formal+"lakefile.toml").includes('version = "1.5.0"'));
for (const n of modules) assert(entries.has(formal+n.replaceAll(".","/")+".lean"),n);
const upstream = text("verification/UPSTREAM.txt").trimEnd().split("\n");
assert.equal(upstream.length,52);
assert.deepEqual(upstream.sort(),modules.filter(n=>n.startsWith("SymmetryOrder")).sort());
const index = text("verification/PROOFS.md");
for (const n of roots) {
  const id='id="proof-'+n.toLowerCase().replaceAll(".","-")+'"';
  const row=index.split("\n").find(s=>s.includes(id));
  assert(row && row.includes(n),n);
  const [,file,line] = /\((formal\/[^#]+)#L(\d+)\)/.exec(row);
  const statement = text("verification/"+file).split("\n")[+line-1];
  const m = /^(theorem|lemma) (\S+)/.exec(statement);
  assert(m && n.endsWith("."+m[2]),n);
  chainLinks.set(n,file+'#L'+line);
}
console.log("PASS  404 modules, 52 upstream sources and 1719 indexed names in the replay transcript");
let links=0, sourceLines=0;
for(const md of [...entries].filter(f=>f.endsWith(".md"))) {
  for(const item of text(md).matchAll(/\]\(([^()\n ]+)\)/g)) {
    const dest=item[1];
    if(dest.startsWith("https://"))continue;
    const [rel,anchor]=dest.split("#");
    let file=rel ? path.posix.join(path.posix.dirname(md),rel):md;
    if(file.endsWith("/")) {
      assert([...entries].some(p=>p.startsWith(file)),md+" -> "+dest);
    } else assert(file==="SHA256SUMS" || entries.has(file),md+" -> "+dest);
    if(anchor?.match(/^L\d+$/)) {
      const line=text(file).split("\n")[Number(anchor.slice(1))-1];
      assert(line && /^(theorem|lemma|def|abbrev|structure|inductive) /.test(line),dest+" "+line);
      const name=md.endsWith("PROOFS.md")?null:text(md).slice(Math.max(0,item.index-100),item.index).match(/\[\x60([\w.]+)\x60$/)?.[1];
      if (name==="Incidence.residual_zero._simp_1_5" && md.endsWith("ROUTES.md")) {
        assert(line.startsWith("theorem residual_zero "),"unexpected generated helper: "+line);
      } else if(name)assert(line.split(" ")[1].split(".").at(-1)===name.split(".").at(-1),name);
      sourceLines++;
    } else if(anchor)assert(text(file).includes('id="'+anchor+'"'),md+" -> "+dest);
    links++;
  }
}
console.log("PASS  "+links+" local Markdown links including "+sourceLines+" source line references");
const displayed = md => [...text(md).matchAll(/^\$\$\n(.+)\n\$\$$/gm)].map(m=>m[1]);
const zh = displayed("paper.md"), en = displayed("paper.en.md");
assert.deepEqual(zh,en);
const numbers=zh.map(s=>s.match(/\\tag\{(\d+)\}/)?.[1]).filter(Boolean);
assert.deepEqual(numbers,Array.from({length:342},(_,i)=>String(i+1)));
const names = md=>[...text(md).matchAll(/\((verification\/formal\/[A-Za-z0-9_/.]+\.lean#L\d+)\)/g)].map(m=>m[1]);
assert.deepEqual(names("paper.md"),names("paper.en.md"));
for(const b of ["paper","paper.en"]) {
  const t=text(b+".typ");
  assert(!/\bsans\(|#scale\(|#raw\(/.test(t),"unexpected conversion markup in "+b);
  const src=n=>t.includes("/"+n+'")');
  for (const n of names(b+".md"))assert(src(n),n);
  assert.equal((t.match(/#pagebreak\(\)/g)||[]).length,181);
  assert.equal((t.match(/#numbered\("/g)||[]).length,342);
  assert.equal((t.match(/#bib\("/g)||[]).length,11);
  assert.equal((t.match(/#fig\("/g)||[]).length,9);
  for(const name of ["doublet","exchange","gaps","separation","returns","orbit","lifetime","samples","ellipse"]){
    assert(t.includes('figures/'+name+'.svg'),name);
    assert(text(b+".md").includes('figures/'+name+'.svg'),name);
  }
  assert.equal(bytes(b+".pdf").subarray(0,5).toString(),"%PDF-");
}
console.log("PASS  bilingual equations ("+zh.length+" displays, 342 numbered), figures and proof links");

// Verify coverage against the texts and against the actual source modules.
const rows=JSON.parse(text("verification/review.json"));
assert.equal(rows.edition,"1.5");
assert.equal(rows.baseline,"af15a56b1f80c5eeb1985c5ebda45a27e1569582");
const reviewed=rows.entries;
const identifiers=(prefix,n)=>Array.from({length:n},(_,i)=>prefix+(i+1));
assert.deepEqual(reviewed.map(o=>o.id).sort(),[
  ...identifiers("D",7), ...identifiers("T",70), ...identifiers("",342),
  ...identifiers("U",17), ...identifiers("A",186)
].sort());
const inUnified=[];
const declared = new Map();
for (const m of modules) {
  const f=formal+m.replaceAll(".","/")+".lean";
  const body=text(f);
  assert(!/\b(sorry|admit|native_decide|sorryAx)\b|^\s*(?:unsafe|partial|axiom)\s/m.test(body),f);
  if(!m.startsWith("Unified.")) continue;
  const ns=body.match(/^namespace (\S+)/m)?.[1];
  assert(ns,f);
  body.split("\n").forEach((line,j)=>{
    const match=line.match(/^(theorem|lemma|structure|def|abbrev|inductive) (\S+)/);
    if(!match) return;
    const n=ns+(m==="Unified.BoundedPrimitive" && ["theorem","lemma"].includes(match[1])?".Primitive.":".")+match[2];
    assert(!declared.has(n),n);
    declared.set(n,f+"#L"+(j+1));
    if(["theorem","lemma"].includes(match[1])) inUnified.push(n);
  });
}
assert.deepEqual(inUnified.sort(),roots.filter(n=>n.startsWith("Unified.")).sort());
assert.deepEqual([...entries].filter(f=>f.startsWith(formal)&&f.endsWith(".lean")).sort(),
  [formal+"Audit.lean",...modules.map(n=>formal+n.replaceAll(".","/")+".lean")].sort());
const build=text("verification/BUILD.txt");
assert(/Build completed successfully \(\d+ jobs\)\.$/.test(build.trimEnd()));
const built=new Set([...build.matchAll(/\] Built (\S+) \(/g)].map(m=>m[1]));
for (const m of modules) assert(built.has(m),"module missing from the release build transcript: "+m);
const query=text("verification/Signatures.lean"),transcript=text("verification/SIGNATURES.txt");
assert(!transcript.includes("⋯"),"an abbreviated proof argument hides part of a signature");
// A polymorphic declaration may print with one or more explicit universe names.
const headers=transcript.split("\n").map(line=>line.replace(/^@\[reducible\] /,"").replace(/^([\w.]+)\.\{[^}]*\}/,"$1"));
for(const m of query.matchAll(/^#print (\S+)/gm)){
  assert(headers.some(h=>h.startsWith("def "+m[1]+" ") || h.startsWith("structure "+m[1]+" ") ||
    h.startsWith("abbrev "+m[1]+" ") || h.startsWith("inductive "+m[1]+" ")),m[1]);
}
const printed=[...query.matchAll(/^#print (\S+)/gm)].map(m=>m[1]);
assert.equal(printed.length,399);
assert.equal(new Set(printed).size,399);
const queries=[...query.matchAll(/^#check (\S+)/gm)].map(m=>m[1]);
assert.deepEqual(queries.slice().sort(),roots.slice().sort(),"signatures must cover all roots once");
const stmtNames=headers.map(l=>l.trimEnd().split(" ")[0]).filter(n=>roots.includes(n));
assert.deepEqual(stmtNames,queries,"missing, repeated or misordered printed theorem");
assert(!/(?:error:|warning:|sorryAx)/.test(transcript));
assert(!/(?:error:|warning:)/.test(build));
assert(verifiedLayout("paper") && verifiedLayout("paper.en"));
function verifiedLayout(file) {
  const content=text(file+".typ");
  return content.includes("<sec-35-13>") && content.includes("<sec-37>") && content.includes("<sec-21>") && content.includes("<sec-34-2>") && content.includes("<sec-20-1>") && content.includes("<sec-19-10>") && content.includes("4,663") &&
    text("layout.typ").includes("Preprint 1.5") && text("layout.typ").includes("预印本 1.5");
}
assert(checkedDoc(text("paper.md")) && checkedDoc(text("paper.en.md")));
function checkedDoc(body) {
  return ["404","4,663","1,719","1,654","65","T1–T70","D1–D7","1.5"].every(k=>body.includes(k));
}
const pathCode=text("verification/ProofPaths.lean");
const selected=[...pathCode.split("private def targets")[1].split("private def starts")[0]
  .matchAll(/\x60([\w.]+)/g)].map(m=>m[1]);
const paths=text("verification/PROOF_PATHS.txt").trim().split("\n").map(l=>l.split(" -> "));
const bridged=rows.orbitSteps.flatMap(r=>r.sources);
assert.equal(selected.length,40);
assert.deepEqual(selected,bridged.map(s=>s.name));
assert.deepEqual(paths.map(p=>p.at(-1)),selected);
assert.deepEqual(paths,bridged.map(s=>s.proofPath));
assert.equal(new Set(paths.flat()).size,67);
assert.equal(paths.filter(p=>p[0]==="Unified.Paper.T28").length,35);
assert.equal(Math.max(...paths.map(p=>p.length-1)),15);
assert.equal(new Set(paths.flatMap(p=>p.slice(1).map((n,i)=>p[i]+"->"+n))).size,62);
const pathRows=index.split("\n").filter(l=>/^\*\*\d+\.\*\* /.test(l));
assert.equal(pathRows.length,40);
for(const [i,p] of paths.entries()){
  assert(p.every(x=>roots.includes(x)));
  assert.equal(new Set(p).size,p.length);
  assert(pathRows[i].startsWith("**"+(i+1)+".** "));
  const links=[...pathRows[i].matchAll(/\((formal\/[^)]+)\)/g)].map(m=>"verification/"+m[1]);
  assert.deepEqual(links,p.map(x=>declared.get(x)));
}
console.log("PASS  40 paths to the sources, 67 distinct named declarations and 62 distinct edges");
// Pair the 507 positive requirements with the independently printed chains.
// The one simplifier-generated helper points to its parent theorem in the index.
const rc=text("verification/RoutePaths.lean");
const routeInputs=[...rc.matchAll(/^  \(\x60([\w.]+), #\[([^\]\n]*)\]\)/gm)]
  .map(m=>[m[1],[...m[2].matchAll(/\x60([\w.]+)/g)].map(k=>k[1])]);
assert.deepEqual(routeInputs,routes.map(([n,has])=>[n,has]));
const chains=text("verification/ROUTE_PATHS.txt").trimEnd().split("\n").map(l=>l.split(" -> "));
const want=routes.flatMap(([n,has])=>has.map(d=>[n,d]));
assert.deepEqual(chains.map(c=>[c[0],c.at(-1)]),want);
assert.equal(new Set(chains.flat()).size,487);
assert.equal(Math.max(...chains.map(c=>c.length-1)),14);
const routeDoc=text("verification/ROUTES.md");
const rendered=routeDoc.split("\n").filter(l=>/^\*\*\d+\.\*\* /.test(l));
const generated="Unified.Incidence.residual_zero._simp_1_5";
chainLinks.set(generated,chainLinks.get("Unified.Incidence.residual_zero"));
const show=n=>"["+String.fromCharCode(96)+n.replace(/^Unified\./,"")+String.fromCharCode(96)+"]("+chainLinks.get(n)+")";
assert.equal(rendered.length,chains.length);
for (const [i,chain] of chains.entries()){
  assert.equal(new Set(chain).size,chain.length);
  assert(chain.every(n=>chainLinks.has(n)),chain);
  assert.equal(rendered[i],"**"+(i+1)+".** "+chain.map(show).join(" → "));
}
assert.deepEqual(routeDoc.split("\n").filter(l=>l.startsWith("排除 / Excluded　")),
  routes.map(r=>"排除 / Excluded　"+r[2].map(show).join(" · ")));
assert.deepEqual(routeDoc.split("\n").filter(l=>/^### \d+ · /.test(l)),
  routes.map((r,i)=>"### "+(i+1)+" · "+show(r[0])));
console.log("PASS  507 required paths in RoutePaths.lean and ROUTES.md, 487 nodes, 111 exclusions");
const results=new Set();
for(const suffix of ["",".en"]) {
  const name="paper"+suffix+".md";
  const body=text(name),review=text("REVIEW"+suffix+".md");
  const bridge=review.split('id="orbit-audit"')[1]?.split("\n## ").slice(0,2).join("\n");
  assert(bridge,"missing comparison with source section 17");
  assert.equal(rows.orbitSource,"aa3e8eb364126bd4de329bddc9659ed24ab9f5aa");
  const linked=bridge.split("\n").filter(l=>l.startsWith("| [§"));
  assert.equal(linked.length,12);
  assert.equal(rows.orbitSteps.length,12);
  assert.equal(new Set(rows.orbitSteps.flatMap(r=>r.sources.map(q=>q.name))).size,40);
  assert.deepEqual(rows.orbitSteps.flatMap(r=>Array.from({length:r.to-r.from+1},(_,i)=>r.from+i)),
    [91,92,...Array.from({length:53},(_,i)=>i+95)]);
  const orig="https://github.com/beiyu252/papers/blob/"+rows.orbitSource+"/symmetry-order-conservation-law/"+name;
  for(const [i,r] of rows.orbitSteps.entries()) {
    assert.equal(r.anchor,"sec-17"+"aabbbbccccdd"[i]);
    assert(linked[i].includes("](verification/PROOFS.md#orbit-step-"+(i+1)+")"));
    assert(linked[i].includes("]("+orig+"#"+r.anchor+")"));
    assert(linked[i].includes("["+r.from+"–"+r.to+"]("+name+"#eq-"+r.from+")"));
    assert(linked[i].includes(" | "+(suffix?r.en:r.zh)+" | "));
    assert.equal(reviewed.find(q=>q.id===String(r.from)).section,r.section);
    assert.deepEqual([...linked[i].matchAll(/\((verification\/formal\/[^)]+)\)/g)].map(m=>m[1]),r.sources.map(q=>q.source));
    for(const ref of r.sources){
      assert(roots.includes(ref.name));
      assert.equal(declared.get(ref.name),ref.source);
    }
  }
  const sections=[...body.matchAll(/<a id="(sec-[^"]+)"><\/a>/g)].map(m=>m[1]);
  assert.equal(sections.length,182);
  assert.equal(new Set(sections).size,182);
  const idsWritten = [...body.matchAll(/<a id="(thm|def)-(\d+)"><\/a>/g)].map(m=>m[1]+"-"+m[2]);
  assert.deepEqual(idsWritten.filter(x=>x.startsWith("def-")),identifiers("def-",7));
  assert.deepEqual(idsWritten.filter(x=>x.startsWith("thm-")),identifiers("thm-",70));
  const ids=body.matchAll(/<a id="(eq-[^"]+)"><\/a>\n\n\$\$\n(.+)\n\$\$/g);
  const displays=[...ids].map(m=>[m[1],m[2]]);
  const expected=reviewed.filter(r=>r.tex).map(({id,tex,target})=>
    [target,tex+(/^\d+$/.test(id)?" \\tag{"+id+"}":"")]);
  assert.deepEqual(displays,expected);
  assert.equal(displays.length,359);
  const typeset=text("paper"+suffix+".typ").split("\n")
    .filter(l=>l.startsWith('#numbered("')||l.startsWith('$ '));
  assert.deepEqual(typeset,reviewed.filter(o=>o.tex).map(o=>o.typst));
  const chunks=text("paper"+suffix+".typ").split("#pagebreak()");
  assert.equal(chunks.length,182);
  const mdSections=body.split(/<a id="sec-[^"]+"><\/a>/).slice(1);
  for(const [i,chunk] of chunks.entries()){
    assert(chunk.includes("<"+sections[i]+">"),sections[i]);
    const link=/verification\/formal\/[A-Za-z0-9_/.]+\.lean#L\d+/g;
    assert.deepEqual(chunk.match(link),mdSections[i].match(link),sections[i]);
  }
  for(const row of reviewed.filter(e=>e.typst))assert(chunks[row.page-1].includes(row.typst),row.id);
  assert.equal((review.match(/<a id="audit-(?:[adtu])?\d+">/g)||[]).length,622);
  for(const row of reviewed) {
    const tag='id="audit-'+row.id.toLowerCase()+'"';
    const line=review.split("\n").find(l=>l.includes(tag));
    const sec="sec-"+row.section.replaceAll(".","-");
    assert.equal(sections[row.page-1],sec,row.id);
    assert(line?.includes("("+name+"#"+row.target+") · "+row.page+" |"),row.id);
    const note=suffix?row.en:row.zh;
    assert(note && line.includes(" | "+note+" | "),row.id+" bilingual note");
    const start=body.indexOf('id="'+sec+'"');
    const stop=body.indexOf('id="'+sections[row.page]+'"');
    const here=body.indexOf('id="'+row.target+'"');
    assert(here>=start && (stop<0||here<stop),row.target);
    if(/^[DT]/.test(row.id)){
      assert(row.sources.some(s=>s.name==="Unified.Paper."+row.id && s.namedTheorem),row.id);
      assert(body.includes("["+String.fromCharCode(96)+"Paper."+row.id+String.fromCharCode(96)+"]("),row.id);
      const n=row.id.slice(1);
      const t=row.id[0]==="D"?(suffix?"Definition ":"定义 "):(suffix?"Theorem ":"定理 ");
      assert(body.slice(here,here+80).includes(t+n),row.id);
    }
    assert.deepEqual([...line.matchAll(/\((verification\/formal\/[^)]+)\)/g)].map(m=>m[1]),
       row.sources.map(r=>r.source),row.id);
    for(const ref of row.sources) {
      const {name:n,source,kind,namedTheorem}=ref;
      const [file,j]=source.split("#L");
      const decl=text(file).split("\n")[Number(j)-1].split(" ");
      assert.equal(kind,decl[0],source);
      assert(n.endsWith("."+decl[1]),n);
      assert.equal(roots.includes(n),namedTheorem,n);
      if(n.startsWith("Unified."))assert.equal(declared.get(n),source,n);
      if(namedTheorem)assert(["theorem","lemma"].includes(kind),n);
      results.add(n);
    }
  }
}
// Check coverage of the whole historical index as well as the new results.
const added=roots.slice(1632);
assert.equal(added.length,87);
assert.equal(results.size,2156);
for (const n of roots) assert(results.has(n),"theorem missing in the review map: "+n);
for (const n of printed.slice(38)) assert(results.has(n),"new definition missing in review: "+n);
console.log("PASS  all 1719 theorem statements, 399 printed declarations and all 87 new results covered");
console.log("PASS  12 steps in the source proof mapped to 40 Lean declarations in both languages");
console.log("PASS  622 bilingual review entries, 7 definitions, 70 theorems, 359 displays in Markdown and Typst, 186 additional steps");
console.log("PASS  "+results.size+" distinct sources in the review and all "+inUnified.length+" public Unified theorems indexed");
