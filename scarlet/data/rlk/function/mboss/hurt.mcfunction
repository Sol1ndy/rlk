# Generic hit on the player. @s = the attacker (hazard marker, projectile, the body for a direct swing);
# it is the knockback source. Inputs: #mbHitPct mb (coefficient %, 100 = registry atk), #cmEl tmp
# (kind; always 0 = physical here), #mbKB mb (knockback steps, 0 none), #mbKBDir mb (0 away from @s, 1 along @s's yaw, 2
# away from the boss body). Raw damage = atk x pct x dmgMul / 10000, then x atkMul / 100. Goes through player/hit_in ->
# player/take_damage: the parry / dodge judge (player/def/judge), the fixed defence. Output: #dodged tmp 1 when the hit was avoided (i-frames, a perfect dodge, a perfect parry), #parT tmp
# the parry tier, #pdg tmp 1 a perfect dodge. One-shot inputs set around the call (hz/hurt, pj/hit, or the module before a
# direct call): #mbNoDodge mb 1 = no dodge and no i-frames for this hit (a #hzNoDodge hazard / #pjNoDodge prop),
# #mbNoParry mb 1 = unparriable (a hazard / prop marked so, mbHzNP / mbPjNP); both 0 again after the call.
# Chapter mode (AZ-CM, cm.md 13.3 / 13.4): one-shot inputs #mbNoRx (no player-side reaction; kept for the library
# options, nothing reads it here: hz/hurt and pj/hit copy their hazard's / prop's option into it) and #mbSrc
# (1 hazard, 2 projectile; 0 = a direct call) and #mbHitStr (넘어뜨리는 세기 0 ~ 2, hz/hurt 가 판정의 mbHzStr 를 넣는다;
# player/hit_in 이 #hitStr sk 로 읽는다); refused while #mbCine 1; after a call that reached the player the hit /
# dodge events #mbHitEv #mbHitEl #mbHitSh #mbHitRA #mbHitSrc / #mbDodgeEv #mbDodgeOk (read and cleared by the module).
# ar FN-1: an attacker with mbBol (a hazard / prop made with the Bond-of-Life option) finishes in mboss/hurt_bol.
scoreboard players set #dodged tmp 0
scoreboard players operation #mbNRIn mb = #mbNoRx mb
scoreboard players set #mbNoRx mb 0
scoreboard players operation #mbSrcIn mb = #mbSrc mb
scoreboard players set #mbSrc mb 0
scoreboard players operation #mbStrIn mb = #mbHitStr mb
scoreboard players set #mbHitStr mb 0
execute unless entity @a[tag=player,scores={dead=0},limit=1] run return 0
execute if score #mbSt mb matches 2 run return 0
execute if score #mbCine mb matches 1 run return 0
scoreboard players set #mbShIn mb 0
scoreboard players operation #mbNRNow mb = #mbNRIn mb
scoreboard players operation #cmDmg tmp = #mbAtk mb
scoreboard players operation #cmDmg tmp *= #mbHitPct mb
scoreboard players operation #cmDmg tmp *= #mbDmgMul mb
scoreboard players operation #cmDmg tmp /= #c10000 mb
# ar FN-1: a Bond-of-Life hit (@s = its hazard / prop with mbBol) goes on in mboss/hurt_bol (+1 command per hit)
execute if score @s mbBol matches 1.. run return run function rlk:mboss/hurt_bol
execute if score #cmDmg tmp matches ..0 run scoreboard players set #cmDmg tmp 1
# fixed stats: x the entry's atkMul / 100 (it stands for roguelike/'s attacker-level factor; the player's fixed defence
# follows in player/take_damage)
scoreboard players operation #cmDmg tmp *= #mbAtkMul mb
scoreboard players operation #cmDmg tmp /= #c100 mb
scoreboard players operation #cmKB tmp = #mbKB mb
kill @e[tag=rlk_plkb_source]
execute if score #cmKB tmp matches 1.. run function rlk:mboss/kb_src
# combat overhaul C: the hit context for player/def/judge (boss class; kind 1 direct / sector / line / disc, 2 projectile,
# 3 ring / full / mask; #mbNoDodge = no dodge and no i-frames, #mbNoParry = unparriable), the attacker = the boss body
function rlk:mboss/hurt_ctx
# 넘어뜨리는 세기: player/hit_in 이 읽고 0 으로 되돌린다. 매번 여기서 정하므로 앞 타격의 값이 남지 않는다(직접 타격 · 투사체 = 0)
scoreboard players operation #hitStr sk = #mbStrIn mb
execute as @a[tag=player,limit=1] run function rlk:player/hit_in
scoreboard players set #mbNoParry mb 0
scoreboard players set #mbNRNow mb 0
kill @e[tag=rlk_plkb_source]
scoreboard players set #mbKBDir mb 0
function rlk:mboss/hurt_ev
