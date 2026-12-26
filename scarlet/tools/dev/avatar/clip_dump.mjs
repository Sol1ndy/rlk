// clip_dump.mjs <out.json> <clip> [module]     the poses of one clip of the avatar as display transforms, and per tick the numbers the
// builder gates on (tools/build_player_runtime.mjs). Reads only; no build needed. Pictures: clip_sheet.py.
// module: a file that exports build() -> {clips: {name: {length, frames: [{tick, pose}]}}}; default: avatar/moves.mjs, for sk*, kd_* and bu* avatar/skills.mjs
import fs from 'node:fs';
import path from 'node:path';
import {fileURLToPath} from 'node:url';
const T=path.resolve(path.dirname(fileURLToPath(import.meta.url)),'../..')+'/';
const [,,out,name,mod=T+`player_motion/avatar/${/^(sk|kd|bu)/.test(name)?'skills':'moves'}.mjs`]=process.argv;
const L=await import(T+'player_motion/cine/lib.mjs'), M=await import(mod), src=await M.build(), clip=src.clips[name];
if(!clip) throw new Error('clips: '+Object.keys(src.clips).join(' '));
// transform() of build_player_rig.mjs (the file runs a build when imported, so its text is cut out)
const text=fs.readFileSync(T+'build_player_rig.mjs','utf8'), cut=(a,b)=>text.slice(text.indexOf(a),text.indexOf(b));
const hair=await import(T+'player_motion/hair.mjs'), transform=new Function('still','HAIR',cut('const attachIds=','const f=x=>')+cut('function transform(pose){','const nbtAt=')+';return transform;')(hair.still,['hair1','hair2','hair3']);
// her ponytail (skin eve): it swings as in a clip that begins out of the stance (hair.mjs)
hair.hang(clip.frames,{});
const rows=[]; let prev=null; const turnOf=(a,b)=>2*Math.acos(Math.min(1,Math.abs(a.reduce((s,x,i)=>s+x*b[i],0))))*180/Math.PI;
for(const {tick,pose} of clip.frames){
  if(clip.gone&&tick>=clip.gone[0]&&tick<=clip.gone[1]){ // nothing of her is to be seen (avatar/skills.mjs: gone)
    prev=null; rows.push({x:0,d:[0,1],dur:1,label:`${name} t${tick}`,parts:{}}); console.log(`t${String(tick).padStart(2)} not to be seen`); continue;
  }
  const v=transform({...pose,weapon_attach:'hand'}), lo=L.lowest(pose), body=L.bladeInBody(pose), parts={};
  let big=0,who=''; for(const [n,s] of Object.entries(v)){ parts[n]={t:s.t,q:s.q,s:s.s||[1,1,1],y:0}; if(prev){const d=turnOf(prev[n].q,s.q); if(d>big){big=d;who=n;}} }
  prev=v; rows.push({x:0,d:[0,1],dur:1,label:`${name} t${tick}`,parts});
  const flag=[lo.body<-.03&&'BODY UNDER FLOOR',lo.sword<-.03&&'SWORD UNDER FLOOR',body>.05&&'BLADE IN BODY',big>75&&'FAST TURN'].filter(Boolean).join(' ');
  console.log(`t${String(tick).padStart(2)} body ${lo.body.toFixed(3)} (${lo.part}) sword ${lo.sword.toFixed(3)} inBody ${body.toFixed(3)} turn ${big.toFixed(0)} (${who}) ${flag}`);
}
fs.writeFileSync(out,JSON.stringify(rows));
