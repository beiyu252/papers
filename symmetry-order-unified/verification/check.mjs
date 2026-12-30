/** Verify the release with Node.js 20+, using only built-in modules.
 *  Checks archived files and links. For proof checking run formal/Audit.lean. */
import assert from "node:assert/strict";
import {createHash} from "node:crypto";
import {readFileSync} from "node:fs";
import path from "node:path";
const base = new URL("../",import.meta.url);
const bytes = f => readFileSync(new URL(f,base));
const text = f => bytes(f).toString("utf8");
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
assert.equal(roots.length,173);
assert.equal(new Set(roots).size,173);
assert.equal(roots.filter(n=>n.startsWith("Unified.")).length,155);
assert.deepEqual([...replay.matchAll(/^checked (.+)$/gm)].map(m=>m[1]),roots);
assert(replay.includes("axioms #[Classical.choice, Quot.sound, propext]"));
assert(replay.trim().endsWith("PASS   modules 78   kernel declarations 1550   roots 173"));
const modules = [...replay.matchAll(/^module (\S+) +declarations /gm)].map(m=>m[1]);
assert.equal(new Set(modules).size,78);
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
console.log("PASS  78 modules, 52 upstream sources and 173 indexed names in the replay transcript");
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
