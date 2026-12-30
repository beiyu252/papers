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
console.log("PASS  SHA-256  "+entries.size+" files");
const formal = "verification/formal/";
const audit = text(formal+"Audit.lean"), replay = text("verification/REPLAY.txt");
const roots = [...audit.split("private def roots")[1].split("def main")[0]
  .matchAll(/^\s*\x60([\w.]+)[,\]]$/gm)].map(m=>m[1]);
assert.equal(roots.length,315);
assert.equal(new Set(roots).size,315);
assert.equal(roots.filter(n=>n.startsWith("Unified.")).length,250);
assert.deepEqual([...replay.matchAll(/^checked (.+)$/gm)].map(m=>m[1]),roots);
assert(replay.includes("axioms #[Classical.choice, Quot.sound, propext]"));
assert(replay.trim().endsWith("PASS   modules 91   kernel declarations 1742   roots 315"));
const modules = [...replay.matchAll(/^module (\S+) +declarations /gm)].map(m=>m[1]);
assert.equal(new Set(modules).size,91);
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
}
console.log("PASS  91 modules, 52 upstream sources and 315 indexed names in the replay transcript");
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
      assert(line && /^(theorem|lemma|def|abbrev|structure) /.test(line),dest+" "+line);
      const name=md.endsWith("PROOFS.md")?null:text(md).slice(Math.max(0,item.index-100),item.index).match(/\[\x60([\w.]+)\x60$/)?.[1];
      if(name)assert(line.split(" ")[1].split(".").at(-1)===name.split(".").at(-1),name);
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
assert.deepEqual(numbers,Array.from({length:38},(_,i)=>String(i+1)));
const names = md=>[...text(md).matchAll(/\((verification\/formal\/[A-Za-z0-9_/.]+\.lean#L\d+)\)/g)].map(m=>m[1]);
assert.deepEqual(names("paper.md"),names("paper.en.md"));
for(const b of ["paper","paper.en"]) {
  const t=text(b+".typ");
  const src=n=>t.includes("/"+n+'")');
  for (const n of names(b+".md"))assert(src(n),n);
  assert.equal((t.match(/#pagebreak\(\)/g)||[]).length,24);
  assert.equal((t.match(/#numbered\("/g)||[]).length,38);
  assert.equal((t.match(/#bib\("/g)||[]).length,11);
  assert.equal((t.match(/#fig\("/g)||[]).length,2);
  assert.equal(bytes(b+".pdf").subarray(0,5).toString(),"%PDF-");
}
console.log("PASS  bilingual equations ("+zh.length+" displays, 38 numbered), figures and proof links");

// Verify coverage against the texts and against the actual source modules.
const rows=JSON.parse(text("verification/review.json"));
assert.equal(rows.edition,"1.1");
const reviewed=rows.entries;
const identifiers=(prefix,n)=>Array.from({length:n},(_,i)=>prefix+(i+1));
assert.deepEqual(reviewed.map(o=>o.id).sort(),[
  ...identifiers("D",3), ...identifiers("T",11), ...identifiers("",38),
  ...identifiers("U",13), ...identifiers("A",12)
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
    const match=line.match(/^(theorem|lemma|structure|def|abbrev) (\S+)/);
    if(!match) return;
    const n=ns+"."+match[2];
    assert(!declared.has(n),n);
    declared.set(n,f+"#L"+(j+1));
    if(["theorem","lemma"].includes(match[1])) inUnified.push(n);
  });
}
assert.deepEqual(inUnified.sort(),roots.filter(n=>n.startsWith("Unified.")).sort());
assert.deepEqual([...entries].filter(f=>f.startsWith(formal)&&f.endsWith(".lean")).sort(),
  [formal+"Audit.lean",...modules.map(n=>formal+n.replaceAll(".","/")+".lean")].sort());
const build=text("verification/BUILD.txt");
assert(build.trimEnd().endsWith("Build completed successfully (2947 jobs)."));
const built=new Set([...build.matchAll(/\] Built (\S+) \(/g)].map(m=>m[1]));
for (const m of modules) assert(built.has(m),"module missing from the release build transcript: "+m);
const query=text("verification/Signatures.lean"),transcript=text("verification/SIGNATURES.txt");
assert(!transcript.includes("⋯"),"an abbreviated proof argument hides part of a signature");
for(const m of query.matchAll(/^#(?:check|print) (\S+)/gm))assert(transcript.includes(m[1]+" "),m[1]);
const results=new Set();
for(const suffix of ["",".en"]) {
  const name="paper"+suffix+".md";
  const body=text(name),review=text("REVIEW"+suffix+".md");
  const sections=[...body.matchAll(/<a id="(sec-[^"]+)"><\/a>/g)].map(m=>m[1]);
  assert.equal(sections.length,25);
  const ids=body.matchAll(/<a id="(eq-[^"]+)"><\/a>\n\n\$\$\n(.+)\n\$\$/g);
  const displays=[...ids].map(m=>[m[1],m[2]]);
  const expected=reviewed.filter(r=>r.tex).map(({id,tex,target})=>
    [target,tex+(/^\d+$/.test(id)?" \\tag{"+id+"}":"")]);
  assert.deepEqual(displays,expected);
  assert.equal(displays.length,51);
  const typeset=text("paper"+suffix+".typ").split("\n")
    .filter(l=>l.startsWith('#numbered("')||l.startsWith('$ '));
  assert.deepEqual(typeset,reviewed.filter(o=>o.tex).map(o=>o.typst));
  const chunks=text("paper"+suffix+".typ").split("#pagebreak()");
  for(const row of reviewed.filter(e=>e.typst))assert(chunks[row.page-1].includes(row.typst),row.id);
  assert.equal((review.match(/<a id="audit-(?:[adtu])?\d+">/g)||[]).length,77);
  for(const row of reviewed) {
    const tag='id="audit-'+row.id.toLowerCase()+'"';
    const line=review.split("\n").find(l=>l.includes(tag));
    const sec="sec-"+row.section.replaceAll(".","-");
    assert.equal(sections[row.page-1],sec,row.id);
    assert(line?.includes("("+name+"#"+row.target+") · "+row.page+" |"),row.id);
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
console.log("PASS  77 review entries in both languages, 3 definitions, 11 theorems, 51 displays in Markdown and Typst, 12 additional steps");
console.log("PASS  "+results.size+" distinct sources in the review and all "+inUnified.length+" public Unified theorems indexed");
