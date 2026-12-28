// Cross-check the offline page against the exact Python receiver.
// From verification, run node check_spheres.mjs [path-to-python].
import {readFileSync} from 'node:fs';
import {fileURLToPath} from 'node:url';
import {spawnSync} from 'node:child_process';
import {runInNewContext} from 'node:vm';
import assert from 'node:assert/strict';

const here = fileURLToPath(new URL('.', import.meta.url));
const html = readFileSync(new URL('./two-sphere.html',import.meta.url),'utf8');
const code = html.match(/<script id="math">([\s\S]*?)<\/script>/)[1];
const evaluate = runInNewContext(code + '\nmodel');
const reports=[];
const band=[['1/6','1/6'],['.1','.26'],['.03','.05'],['1/8','1/7'],
  ['.22','.23'],['.12','.42'],['1/2','1/2'],['.31','.34']];
for (const a of band) for (const b of band) for (const c of band)
  reports.push([[['1',...a],['2',...b],['4',...c]],'1','1/4']);
for (const G of ['1','3/7','2','9/2']) for (const old of ['1/2','1/5','0','']) {
  for (const l of [1,2,3,4,5,6]) for (const k of [0,1,3,6,36,1001]) {
    const data=[1,2,3].map(r=>[String(r),r**6+'/'+((l+1)*(r**6+k))]);
    reports.push([data,G,old]);
  }
  const dust=[3n,4n,5n].map(w=>{
    const a=3n*w**3n;
    return [(8n*w*w)+'/15',(5n*a**4n)+'/'+(2n*(5n*a**4n+144n))];
  });
  reports.push([dust,G,old]);
  for (const rows of [
    [['1','0'],['3','0']],
    [['1','1/4'],['2','32/65'],['3','1/4']],
    [['1','1/4'],['2','0']],
    [['1','.249','.251'],['2','.491','.494']],
    [['1','.2','.25'],['2','.25']],
    [['1','.2'],['1','.25']],
    [['0','.2'],['1','.25']],
    [['1','1/4'],['2','1/2']],
    [['1','1e-18'],['2','1e-18']],
    [['1','0','1/5'],['2','.25']],
    [['1','1/0'],['2','.25']],
    [['1','1/4'],['2','32/65'],['3','729/1460']]
  ]) reports.push([rows,G,old]);
}
const ref = spawnSync(process.argv[2]||'python',['-B','-c',
  'import json,sys,two_sphere as t\n'+
  'for obs,g,old in json.load(sys.stdin):\n'+
  '    try: print(json.dumps(t.receive(obs,g,old or None,64)))\n'+
  '    except ValueError: print("null")\n'
],{cwd:here,encoding:'utf8',input:JSON.stringify(reports),maxBuffer:16*1024*1024});
if (ref.error) throw ref.error;
assert.equal(ref.status,0,ref.stderr);
const lines=ref.stdout.trim().split(/\r?\n/).map(s=>JSON.parse(s));
assert.equal(lines.length,reports.length);
const counts={dark:0,unique:0,bounded:0,rejected:0};
for (const [n,r] of reports.entries()) {
  const oracle=lines[n];
  let result=null;
  try { result=evaluate(...r); }
  catch (e) {
    if (oracle!==null || !['empty','badR','mixed','openDark','invalid','repeat'].includes(e.message)) throw e;
  }
  if (oracle===null) {
    assert.equal(result,null,JSON.stringify(r));
    counts.rejected++;
    continue;
  }
  counts[oracle.status]++;
  assert.equal(result.state,oracle.status);
  for (const [key,col] of Object.entries({I:'current_sum',M:'mass_enclosure',K:'signal',Q:'mass_squared'})) {
    assert.deepEqual(result[key] && Array.from(result[key],String), oracle[col]);
  }
  assert.equal(result.test,oracle.stored_compatible??null);
}
assert.ok(Object.values(counts).every(n=>n>0));
console.log('Two-sphere page and Python agree on',reports.length,'rational inputs.',counts);
