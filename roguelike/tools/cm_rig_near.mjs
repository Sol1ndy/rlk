// Round Z (lane ZM): the every-tick path of the chapter-1 display rigs (sw / ar / fm / im / sh / cn), made cheaper with the
// same result. Used by build_swordsman.mjs, build_casters_archer.mjs, build_shield.mjs and build_cannon.mjs: each passes the
// text it has always written for <kind>/rig/tick, rig/frozen and rig/pose/* through here.
//
// What a rig tick cost per mob per tick, and what replaces it:
//  - rig/select walked every loaded entity twice (untag, tag by cmId), and the tick walked them again for the part count,
//    the keep-alive mark, the move, the flash and the final untag.  -> rig/near looks only within R blocks of the brain (the
//    parts were moved onto the brain in the previous tick); only when that does not find the whole rig (a brain carried
//    farther than R in one tick, a missing part, /reload) does rig/far run the old whole-world select, count and rebuild,
//    and then puts the parts on the brain so that the rest of the tick finds them near.
//  - `data get entity @s Pos[..]` twice on the brain (a husk: the whole mob is serialised, 33 us each on the real server) to
//    know whether it walks.  -> the same two numbers from the rig's anchor marker, which the tick has just moved to the same
//    place (a marker's NBT is a few us). rig/pos_far reads the brain itself when it is not exactly at the function's place.
//  - ar / fm / im / cn marked "every owner-linked attachment" by testing the cmId of every rlk_cmlink entity of every mob.
//    -> own parts by their tag; the id test only for linked things that are not rig parts and not marked yet.
// The legacy rig/select is unchanged and still used by hurt / die / death_tick / rebuild / break / aim.
export const R=8;
const RIGS=['sw','ar','fm','im','sh','cn'];
const notRig=RIGS.map(k=>`tag=!rlk_${k}_rig`).join(',');
const once=(text,from,to,what)=>{
 const i=text.indexOf(from);
 if(i<0||text.indexOf(from,i+from.length)>=0)throw new Error('cm_rig_near: expected exactly one '+what);
 return text.replace(from,to);
};
export const bound=(kind,text)=>text.replaceAll(`@e[tag=rlk_${kind}_this`,`@e[tag=rlk_${kind}_this,distance=..${R}`);
// opts: count = parts + anchor; move = false when the tick does not always put every part on the brain (cn): the later
// selectors of such a tick stay as they were.
export function rigTick(kind,text,{count,move=true}){
 const sel=`function rlk:cm/${kind}/rig/select\nexecute store result score #${kind}Count tmp if entity @e[tag=rlk_${kind}_this]\nexecute unless score #${kind}Count tmp matches ${count} run function rlk:cm/${kind}/rig/rebuild\nexecute unless score #${kind}Count tmp matches ${count} run function rlk:cm/${kind}/rig/select`;
 text=once(text,sel,`function rlk:cm/${kind}/rig/near`,'select block in '+kind+'/rig/tick');
 const all=`execute as @e[tag=rlk_cmlink] if score @s cmId = #${kind}Id tmp run tag @s add rlk_cmsync`;
 if(text.includes(all))text=once(text,all,`tag @e[tag=rlk_${kind}_this] add rlk_cmsync\nexecute as @e[tag=rlk_cmlink,tag=!rlk_cmsync,${notRig}] if score @s cmId = #${kind}Id tmp run tag @s add rlk_cmsync`,'attachment line');
 const pos=`execute store result score #${kind}X tmp run data get entity @s Pos[0] 1000\nexecute store result score #${kind}Z tmp run data get entity @s Pos[2] 1000`;
 if(text.includes(pos)){
  if(!move)throw new Error('cm_rig_near: '+kind+' reads Pos but does not always move its parts');
  const anchor=`@e[type=minecraft:marker,tag=rlk_${kind}_anchor,tag=rlk_${kind}_this,distance=..0.01,limit=1]`;
  text=once(text,pos,`execute store result score #${kind}X tmp run data get entity ${anchor} Pos[0] 1000\nexecute store result score #${kind}Z tmp run data get entity ${anchor} Pos[2] 1000\nexecute unless entity @s[distance=..0.000001] run function rlk:cm/${kind}/rig/pos_far`,'Pos lines');
 }
 // `distance=` is measured from the function's place: a tick that works from a second place could not be bounded like this
 if(move&&text.split('\n').some(l=>!l.startsWith('#')&&/( at @s | at @e\[| positioned | summon ).*@e\[tag=rlk_\w+_this/.test(l)))throw new Error('cm_rig_near: '+kind+'/rig/tick works from a second place');
 return move?bound(kind,text):text;
}
export function rigFns(kind,{count,move=true}){
 const out={};
 out.near=`# round Z: this brain's rig, looked for within ${R} blocks only (tools/cm_rig_near.mjs). Not all there -> rig/far.
scoreboard players operation #${kind}Id tmp = @s cmId
execute as @e[tag=rlk_${kind}_rig,distance=..${R}] if score @s cmId = #${kind}Id tmp run tag @s add rlk_${kind}_this
execute store result score #${kind}Count tmp if entity @e[tag=rlk_${kind}_this,distance=..${R}]
execute unless score #${kind}Count tmp matches ${count} run function rlk:cm/${kind}/rig/far`;
 out.far=`# round Z: the rig is not whole within ${R} blocks (the brain was carried far in one tick, a part is missing, /reload):
# the whole-world select, count and rebuild as before${move?', then the parts onto the brain (the tick moves them there anyway)':''}.
function rlk:cm/${kind}/rig/select
execute store result score #${kind}Count tmp if entity @e[tag=rlk_${kind}_this]
execute unless score #${kind}Count tmp matches ${count} run function rlk:cm/${kind}/rig/rebuild
execute unless score #${kind}Count tmp matches ${count} run function rlk:cm/${kind}/rig/select${move?`\ntp @e[tag=rlk_${kind}_this] ~ ~ ~`:''}`;
 if(move)out.pos_far=`# round Z: the brain is not exactly at the function's place (moved inside this tick): read its own position as before.
execute store result score #${kind}X tmp run data get entity @s Pos[0] 1000
execute store result score #${kind}Z tmp run data get entity @s Pos[2] 1000`;
 return out;
}
// One call per written function: `name` is relative to cm/ ('<kind>/rig/tick'), `write(name, text)` writes another cm function.
export function rigFile(name,text,write){
 const m=/^(sw|ar|fm|im|sh|cn)\/rig\/(tick|frozen|pose\/.+)$/.exec(name);
 if(!m)return text;
 const kind=m[1],move=kind!=='cn';
 if(m[2]!=='tick')return move?bound(kind,text):text;
 const c=new RegExp(`execute unless score #${kind}Count tmp matches (\\d+) run function rlk:cm/${kind}/rig/rebuild`).exec(text);
 if(!c)throw new Error('cm_rig_near: no part count in '+name);
 const opts={count:Number(c[1]),move};
 for(const [k,v] of Object.entries(rigFns(kind,opts)))write(`${kind}/rig/${k}`,v);
 return rigTick(kind,text,opts);
}
