// The player avatar's rig: models and atlas entries (resource pack), the pose -> display transform, the mount on the avatar; and the
// entry point of everything built on it:
//   build_player_runtime.mjs  char/motion/**: the runtime and its frames (the avatar's motions: tools/player_motion/avatar/moves.mjs)
//   build_player_beat.mjs     char/motion/{beat,death}/**: the perfect parry / dodge and the death (tools/player_motion/beat/clips.json)
//   build_player_cine.mjs     char/cine/**: the cutscene actor (tools/player_motion/cine/**)
//   player_motion/hair.mjs    the ponytail of the skins with "hair" in skins.json: three more displays, their motion worked out here; hair_look.mjs: how it and the hairpin look
// How it works and why: tools/dev/plan/split/avatar.md. Existing skin PNGs are reused; all geometry and keyframes are local sources.
// Another skin: its picture and a line in tools/player_motion/cine/skin/skins.json, a line in char/load_cur and in settings/room/ui_draw (tools/build_skin_room.py checks them).
// node tools/build_player_rig.mjs --datapack <pack> --resourcepack <unpacked pack> [--no-hair: a trial build, the hair hangs straight down]
import fs from 'node:fs';
import path from 'node:path';
import {fileURLToPath} from 'node:url';
import {buildRuntime} from './build_player_runtime.mjs';
import {buildCine,cineAtlas,SKINS} from './build_player_cine.mjs';
import {beatClips,buildBeat,glint} from './build_player_beat.mjs';
import {buildPlayerSword} from './player_sword.mjs';
import {paintWeaponTextures,spriteId} from './weapon_paint.mjs';
import {hang,settle,still} from './player_motion/hair.mjs';
import {headBoxes,linkModels} from './player_motion/hair_look.mjs';
const here=path.dirname(fileURLToPath(import.meta.url));
const arg=n=>{const i=process.argv.indexOf(n);return i<0?undefined:process.argv[i+1];};
const dpRoot=path.resolve(arg('--datapack')||path.join(here,'..'));
if(!arg('--resourcepack'))throw new Error('Provide --resourcepack.');
const rpRoot=path.resolve(arg('--resourcepack'));
const dst=path.join(dpRoot,'data/rlk/function/char/motion');
const assets=path.join(rpRoot,'assets/rlk');
const put=(p,s)=>{fs.mkdirSync(path.dirname(p),{recursive:true});fs.writeFileSync(p,s.endsWith('\n')?s:s+'\n','utf8');};
// the functions are written at the very end: a check that fails before leaves the pack as it was
const files=new Map(),fn=(n,s)=>files.set(path.join(dst,n+'.mcfunction'),s);
const json=(p,o)=>put(p,JSON.stringify(o,null,2));
// (hair1 .. hair3: only for a skin with hair; for the others these displays are not there and their lines find nothing)
const HAIR=['hair1','hair2','hair3'],parts=['head','body','right_arm','right_forearm','left_arm','left_forearm','right_leg','right_shin','left_leg','left_shin','weapon',...HAIR];
// Round Z (lane ZV; tools/dev/plan/combat/zv_progress.md): the rig RIDES the avatar. A display that is teleported to the avatar
// every tick is moved on the client by its own one-tick interpolation with no queue, while the camera (the player on the
// seat on the mannequin) follows the mannequin's stepped interpolation, which buffers late packets: the body trailed the
// camera by a tick of travel and dropped back / snapped forward on every late packet. A passenger is placed by its vehicle
// on the client in the same tick as the camera's own chain (ClientLevel.tickPassenger -> Entity.positionRider), so the
// offset is zero whatever the packet timing.
//  - A mannequin carries its passengers at its height: 1.8 b x its scale (Avatar.STANDING_DIMENSIONS, attachment fallback
//    AT_HEIGHT). RIDE_Y is taken out of every display translation (nbt()), the displays are summoned RIDE_Y above the feet
//    and mounted (ride/on); a rig display's entity position is always the avatar's feet + RIDE_Y.
//  - Nothing teleports the rig any more (a `tp` dismounts a passenger): the yaw is set with `rotate` (char/motion/yaw).
//  - ride/late (scheduled 1 t from char/motion/tick = the end of the same server tick, after every tick function, before the
//    entities move): mounts a rig that is not riding; while the rider point is not at 1.8 b (the avatar shrunk by a camera hold's
//    veil) the rig is dismounted and kept at feet + RIDE_Y by `tp`.
//  - width / height 0: no frustum culling (the cull box starts at the entity's y, which is now over the head).
const RIDE_Y=1.8;
const RIDER='rlk_prd';
// The displays have fixed UUIDs: a pose line finds its display at once instead of searching every entity for a tag.
const uidN=n=>n==='arc'?16:parts.indexOf(n);
const uid=n=>`524c4b50-4d52-4947-8000-0000000000${uidN(n).toString(16).padStart(2,'0')}`;
uid.ints=n=>`[I;${parseInt('524c4b50',16)},${parseInt('4d524947',16)},-2147483648,${uidN(n)}]`;
const spanOf=elements=>[Math.min(...elements.flatMap(el=>[el.from[1],el.to[1]])),Math.max(...elements.flatMap(el=>[el.from[1],el.to[1]]))];
const attachIds={hand:0,back:1,world:2};
const zeros=[0,0,0];
const fields=['shift','root','torso','head','right_arm','right_elbow','left_arm','left_elbow','right_leg','right_knee','left_leg','left_knee','weapon','weapon_shift'];
const neutral=()=>Object.fromEntries([...fields.map(k=>[k,[0,0,0]]),['weapon_scale',[1,1,1]]]);
const rad=d=>d*Math.PI/180;
function mul(a,b){const[x,y,z,w]=a,[X,Y,Z,W]=b;return[w*X+x*W+y*Z-z*Y,w*Y-x*Z+y*W+z*X,w*Z+x*Y-y*X+z*W,w*W-x*X-y*Y-z*Z];}
function quat(e=zeros){const[x,y,z]=e.map(a=>rad(a)/2);return mul(mul([0,0,Math.sin(z),Math.cos(z)],[0,Math.sin(y),0,Math.cos(y)]),[Math.sin(x),0,0,Math.cos(x)]);}
const rot=(q,v)=>mul(mul(q,[...v,0]),[-q[0],-q[1],-q[2],q[3]]).slice(0,3);
const add=(a,b)=>a.map((x,i)=>x+b[i]);
const f=x=>(Math.abs(x)<0.0000005?0:x).toFixed(6)+'f';
const arr=a=>'['+a.map(f).join(',')+']';
// pose.weapon_attach (D3): "hand" (default) = right forearm + weapon_shift + weapon euler; "back" = torso frame
// from the neck point with pose.sheath {offset,euler,scale}, weapon/weapon_shift ignored; "world" = detached in
// the clip frame (feet origin, rig yaw): translation weapon_shift, rotation weapon, no shift/root/torso.
function transform(pose){
 const p={...neutral(),...pose},root=quat(p.root),body=quat(p.torso),hip=add([0,.75,0],p.shift),out={};
 const attach=pose.weapon_attach||'hand';
 if(!(attach in attachIds))throw new Error(`Unknown weapon_attach "${attach}".`);
 const top=add(hip,rot(body,[0,.75,0]));
 out.body={t:top,q:body};out.head={t:top,q:mul(body,quat(p.head))};
 for(const [side,sign]of[['right',-1],['left',1]]){
  const shoulder=add(hip,rot(body,[sign*.34375,.625,0]));
  const arm=mul(body,quat(p[side+'_arm']));
  const elbow=add(shoulder,rot(arm,[0,-.25,0]));
  const fore=mul(arm,quat(p[side+'_elbow']));
  out[side+'_arm']={t:shoulder,q:arm};out[side+'_forearm']={t:elbow,q:fore};
  const leg=quat(p[side+'_leg']),pelvis=add(hip,[sign*.125,0,0]);
  out[side+'_leg']={t:pelvis,q:leg};
  out[side+'_shin']={t:add(pelvis,rot(leg,[0,-.375,0])),q:mul(leg,quat(p[side+'_knee']))};
  if(side!=='right')continue;
  if(attach==='back'){
   const mount=pose.sheath;
   if(!mount)throw new Error('weapon_attach "back" needs the character sheath mount.');
   out.weapon={t:add(top,rot(body,mount.offset)),q:mul(body,quat(mount.euler)),s:p.weapon_scale.map(x=>x*(mount.scale??1))};
  }else if(attach==='world')out.weapon={t:[...p.weapon_shift],q:quat(p.weapon),s:p.weapon_scale};
  else out.weapon={t:add(add(elbow,rot(fore,[0,-.34375,0])),rot(fore,p.weapon_shift)),q:mul(fore,quat(p.weapon)),s:p.weapon_scale};
 }
 for(const [name,value] of Object.entries(out)){
  if(!(name==='weapon'&&attach==='world')){value.t=add(hip,rot(root,value.t.map((x,i)=>x-hip[i])));value.q=mul(root,value.q);}
  // item_display model Y180 is applied after the NBT matrix. Preserve hand side.
  value.t=[value.t[0],value.t[1],-value.t[2]];
  value.q=[-value.q[0],-value.q[1],value.q[2],value.q[3]];
 }
 // the ponytail (pose.hair: hair.mjs) hangs in the rig's frame, not in the hips'
 (pose.hair||still(p)).forEach(({t,q},i)=>{out[HAIR[i]]={t:[t[0],t[1],-t[2]],q:[-q[0],-q[1],q[2],q[3]]};});
 return out;
}
const nbtAt=(v,dy)=>`{translation:${arr([v.t[0],v.t[1]-dy,v.t[2]])},left_rotation:${arr(v.q)},scale:${arr(v.s||[1,1,1])},right_rotation:[0f,0f,0f,1f]}`;
// nbt: a riding display (feet origin - RIDE_Y); nbtFeet: a display standing at the feet (the beat's debug frames).
const nbt=v=>nbtAt(v,RIDE_Y),nbtFeet=v=>nbtAt(v,0);
function skinFaces(u,v,w,h,d,start=0,end=h){
 // tintindex 0: the item's custom_model_data colour tints the skin (the red of the burst skills, a hit) or marks it for the item shader
 // (the perfect dodge's crimson: char/motion/beat/tint_on); white (the default) leaves it as painted.
 // The top and the bottom: a skin's picture has her right side on the left and her back at the top there, the model her left and her front.
 const face=(a,b,c,e)=>({uv:[a/4,b/4,c/4,e/4],texture:'#skin',tintindex:0});
 return{east:face(u,v+d+start,u+d,v+d+end),north:face(u+d,v+d+start,u+d+w,v+d+end),west:face(u+d+w,v+d+start,u+2*d+w,v+d+end),south:face(u+2*d+w,v+d+start,u+2*d+2*w,v+d+end),up:face(u+d+w,v+d,u+d,v),down:face(u+d+2*w,v,u+d+w,v+d)};
}
const skinBox=(from,to,uv,start,end,inflate=0)=>({from:from.map(x=>x-inflate),to:to.map(x=>x+inflate),faces:skinFaces(...uv,start,end)});
function bodyModels(char){
 const part=(name,elements)=>{
  json(path.join(assets,'models/item/player_motion',char,name+'.json'),{ambientocclusion:false,textures:{skin:'rlk:skin/'+char,particle:'rlk:skin/'+char},elements});
  json(path.join(assets,'items/player_motion',char,name+'.json'),{model:{type:'minecraft:model',model:`rlk:item/player_motion/${char}/${name}`,tints:[{type:'minecraft:custom_model_data',index:0,default:16777215}]}});
 };
 const specs={
  head:{from:[4,8,4],to:[12,16,12],uv:[0,0,8,8,8],over:[32,0,8,8,8],start:0,end:8,inflate:.5},
  body:{from:[4,-4,6],to:[12,8,10],uv:[16,16,8,12,4],over:[16,32,8,12,4],start:0,end:12,inflate:.25},
  right_arm:{from:[6.5,4,6],to:[9.5,10,10],uv:[40,16,3,12,4],over:[40,32,3,12,4],start:0,end:6,inflate:.25},
  right_forearm:{from:[6.5,2,6],to:[9.5,8,10],uv:[40,16,3,12,4],over:[40,32,3,12,4],start:6,end:12,inflate:.25},
  left_arm:{from:[6.5,4,6],to:[9.5,10,10],uv:[32,48,3,12,4],over:[48,48,3,12,4],start:0,end:6,inflate:.25},
  left_forearm:{from:[6.5,2,6],to:[9.5,8,10],uv:[32,48,3,12,4],over:[48,48,3,12,4],start:6,end:12,inflate:.25},
  right_leg:{from:[6,2,6],to:[10,8,10],uv:[0,16,4,12,4],over:[0,32,4,12,4],start:0,end:6,inflate:.25},
  right_shin:{from:[6,2,6],to:[10,8,10],uv:[0,16,4,12,4],over:[0,32,4,12,4],start:6,end:12,inflate:.25},
  left_leg:{from:[6,2,6],to:[10,8,10],uv:[16,48,4,12,4],over:[0,48,4,12,4],start:0,end:6,inflate:.25},
  left_shin:{from:[6,2,6],to:[10,8,10],uv:[16,48,4,12,4],over:[0,48,4,12,4],start:6,end:12,inflate:.25}
 };
 for(const[name,s]of Object.entries(specs))part(name,[skinBox(s.from,s.to,s.uv,s.start,s.end),skinBox(s.from,s.to,s.over,s.start,s.end,s.inflate),...(name==='head'?headBoxes(char):[])]);
 const hair=SKINS.find(s=>s.k===char).hair;
 if(hair)linkModels().forEach((elements,i)=>part(HAIR[i],elements));
 figure(char,hair);
}
// The whole figure as one item (the white room of the skins: settings/room/figs): the ten parts in a quiet pose, her hair at rest, and the ground under it (tools/build_skin_room.py).
// transform() gives a part the way a display takes it (a display turns its model half round); inside one model that turn is taken out again. The model's middle lies one
// block over the soles: it turns about its waist.
function figure(char,hair){
 const quiet={...neutral(),right_arm:[0,0,-7],left_arm:[0,0,7],right_elbow:[6,0,0],left_elbow:[6,0,0],right_leg:[0,0,-1.5],left_leg:[0,0,1.5]},pose=transform({...quiet,hair:settle(quiet).hair});
 const r6=x=>Math.abs(x)<5e-7?0:+x.toFixed(6);
 const models=parts.filter(n=>n!=='weapon'&&(hair||!HAIR.includes(n))).map(n=>{
  const{t,q:[x,y,z,w]}=pose[n],q=[-x,y,-z,w],half=rot(q,[.5,.5,.5]);
  return{type:'minecraft:model',model:`rlk:item/player_motion/${char}/${n}`,transformation:{translation:[.5-t[0]-half[0],t[1]-.5-half[1],.5-t[2]-half[2]].map(r6),left_rotation:q.map(r6),scale:[1,1,1],right_rotation:[0,0,0,1]}};
 });
 models.push({type:'minecraft:model',model:'rlk:item/skin/shadow',tints:[{type:'minecraft:constant',value:0}]});
 json(path.join(assets,'items/player_motion',char,'figure.json'),{model:{type:'minecraft:composite',models}});
}
const weaponSpan={}; // model px along +Y (butt..tip) per weapon model, for the sheath sparkle lines
function weaponModels(){
 // 플레이어의 칼(player_sword.mjs). 그림은 weapon_paint.mjs 가 그린다. 모델에는 쓰는 그림만 적는다.
 paintWeaponTextures(rpRoot);
 for(const[name,elements]of Object.entries({sword:buildPlayerSword()})){
  for(const el of elements)for(const v of[...el.from,...el.to])if(v<-16||v>32)throw new Error(name+': element outside -16..32');
  weaponSpan[name]=spanOf(elements);
  // the player's sword takes a colour like the body's parts: red while a burst skill glows (char/motion/tint/red)
  const own=name==='sword',tinted=own?elements.map(el=>({...el,faces:Object.fromEntries(Object.entries(el.faces).map(([k,f])=>[k,{...f,tintindex:0}]))})):elements;
  const used=[...new Set(elements.flatMap(el=>Object.values(el.faces).map(f=>f.texture.slice(1))))];
  const textures=Object.fromEntries(used.map(n=>[n,spriteId(n)]));textures.particle=textures[used[0]];
  json(path.join(assets,'models/item/player_motion/weapons',name+'.json'),{ambientocclusion:false,textures,elements:tinted});
  json(path.join(assets,'items/player_motion/weapons',name+'.json'),{model:{type:'minecraft:model',model:'rlk:item/player_motion/weapons/'+name,...(own&&{tints:[{type:'minecraft:custom_model_data',index:0,default:16777215}]})}});
 }
 glint(rpRoot);
}
// one display's pose: reached in d ticks from what the client shows now
const poseLine=(name,v,d=1)=>`data merge entity ${uid(name)} {interpolation_duration:${d},start_interpolation:0,transformation:${nbt(v)}}`;
// Gold sparkle particles for drawing/sheathing. Display translations are ^left ^up ^forward from the
// feet in the rig's yaw frame, so a transformed weapon point can be used directly.
const GOLD='minecraft:dust{color:[1.0,0.84,0.38],scale:0.55}';
const coord=x=>{const r=Math.round(x*1000)/1000;return Object.is(r,-0)||r===0?'0':String(r);};
const local=v=>`^${coord(v[0])} ^${coord(v[1])} ^${coord(v[2])}`;
const handSpark=v=>[`particle ${GOLD} ${local(v.t)} 0.1 0.12 0.1 0 8`,`particle minecraft:end_rod ${local(v.t)} 0.05 0.08 0.05 0.01 2`];
function backSpark(v,weapon){
 // Points along the model's +Y axis (grip [8,8,8]) as placed by the back mount.
 const[lo,hi]=weaponSpan[weapon]||[0,16],points=[];
 for(let i=0;i<=6;i++)points.push(add(v.t,rot(v.q,[0,v.s[1]*((lo+(hi-lo)*i/6)-8)/16,0])));
 return[...points.map(point=>`particle ${GOLD} ${local(point)} 0.04 0.05 0.04 0 2`),`particle minecraft:end_rod ${local(points[3])} 0.06 0.25 0.06 0.01 2`];
}
weaponModels();
// The camera (and the death room) seats the player on an invisible entity. Each time the client shows its action bar hint 'press … to
// dismount' for a tick or more. Nothing else in this pack is ridden: the hint is blank. (Merged: tools/build_player_hud.py has keys
// in the same files.)
for(const l of ['en_us','ko_kr']){
 const f=path.join(rpRoot,'assets/minecraft/lang',l+'.json'),have=fs.existsSync(f)?JSON.parse(fs.readFileSync(f,'utf8')):{};
 json(f,Object.fromEntries(Object.entries({...have,'mount.onboard':''}).sort(([a],[b])=>a<b?-1:1)));
}
const atlasPath=path.join(rpRoot,'assets/minecraft/atlases/items.json');
const atlas=fs.existsSync(atlasPath)?JSON.parse(fs.readFileSync(atlasPath,'utf8')):{sources:[]};
// The skins (build_player_cine.mjs).
cineAtlas(atlas);
// Round Z (lane ZV): the rig rides the avatar (see RIDE_Y at the top). ${RIDER} = every display that rides it (the parts rlk_pm
// and the slash trail).
const RIDERS=`@e[type=minecraft:item_display,tag=${RIDER}]`,AV='@e[type=minecraft:mannequin,tag=rlk_av,limit=1]';
fn('ride/on',['# Generated by build_player_rig.mjs (round Z, lane ZV). Any executor: every rig display mounts the avatar (a display that',
 '# already rides fails silently). On the client a passenger is placed by its vehicle in the same tick as the camera\'s own',
 '# chain (player -> seat -> avatar): the body cannot trail or step, whatever the packet timing. The rider point of a',
 `# standing mannequin at scale 1 is its height, ${RIDE_Y} b: every rig translation has that taken out.`,
 `execute as ${RIDERS} run ride @s mount ${AV}`].join('\n'));
fn('ride/held',['# Generated by build_player_rig.mjs (round Z, lane ZV; from ride/late). The avatar\'s rider point is not at its standing',
 `# height (shrunk by a camera hold's veil: mboss/cam/veil_in): the rig is taken off`,
 `# and kept where it would ride, ${RIDE_Y} b over the avatar's feet (a tp without rotation keeps each display's yaw).`,
 `execute if score #pmRd tmp matches 1 as ${RIDERS} run ride @s dismount`,
 `execute at ${AV} run tp ${RIDERS} ~ ~${RIDE_Y} ~`].join('\n'));
fn('ride/late',['# Generated by build_player_rig.mjs (round Z, lane ZV). No executor: scheduled 1 t by char/motion/tick, which',
 '# the game runs at the end of the SAME server tick - after every tick function (ServerLevel.tickTime raises the game time',
 '# and runs the queue; MinecraftServer.tickChildren runs the functions first), before the entities move. So a camera hold',
 '# that starts later in rlk:tick (mboss/cam/hold shrinks the avatar) is seen in its own tick: the client never draws the rig',
 '# at a shrunk rider point.',
 `execute store result score #pmSc tmp run attribute ${AV} minecraft:scale get 1000`,
 'scoreboard players set #pmRd tmp 0',
 `execute as @e[type=minecraft:item_display,tag=${RIDER},limit=1] on vehicle run scoreboard players set #pmRd tmp 1`,
 'execute unless score #pmSc tmp matches 1000 run return run function rlk:char/motion/ride/held',
 'execute if score #pmRd tmp matches 0 run function rlk:char/motion/ride/on'].join('\n'));
json(atlasPath,atlas);
// The cutscene actor (hr_design.md §5.3): char/cine/**, the part models and tools/player_motion/cine/{<clip>,manifest}.json.
buildCine({dpRoot,rpRoot,here,transform,bodyModels});
const beat=beatClips(here,buildPlayerSword());
hang(beat.death.frames,{blend:2});                       // (the perfect parry and dodge get their hair with the avatar's other clips: avatar/hair_play.mjs)
const runtime=buildRuntime({fn,dpRoot,parts,uid,poseLine,nbt,transform,handSpark,backSpark,RIDE_Y,RIDER,beat});
const beatReport=buildBeat({fn,dpRoot,parts,uid,poseLine,nbtFeet,transform,weaponSpan,arg,beat,lie:runtime.lie});
for(const line of runtime.warn)console.log('avatar pose: '+line);
// own output only: what an older build wrote and this one does not would stay in the pack
for(const old of ['beat','death','ride','arc','c','clip','clips','combat','events','go','hair','hurt','l','legs','lite','loco','sheath','tint','turn'])fs.rmSync(path.join(dst,old),{recursive:true,force:true});
for(const old of fs.existsSync(dst)?fs.readdirSync(dst):[])if(old.endsWith('.mcfunction'))fs.rmSync(path.join(dst,old));
for(const[p,s]of files)put(p,s);
console.log(`Built the player avatar: ${runtime.clips} clips (beat: ${beatReport.length} frames floor-checked).`);
