# One hit per hazard: an avoided hit (i-frames, a dodge, a perfect parry) also consumes it. #hzRearm hazards arm again
# mbHzRA ticks later; #hzNoDodge hazards ignore dodges and i-frames (mboss/hurt with #mbNoDodge 1); unparriable ones
# (mbHzNP) pass #mbNoParry 1. Its volley group (mbHzG): one volley / one swing = one answer (mboss/grp_hit).
# AP-FW (cm.md 13.7, 13.11): refused while #mbCine 1 without being consumed (it can still hit after the cine); a
# per-mille hazard (#hzPm) hits through mboss/pl_dot (hz/hurt_pm).
execute if score #mbCine mb matches 1 run return 0
scoreboard players set @s mbHzHit 1
execute if score @s mbHzRA matches 1.. run function rlk:mboss/hz/rearm_at
scoreboard players set #hzHit mb 1
execute if score @s mbHzPm matches 1.. run return run function rlk:mboss/hz/hurt_pm
scoreboard players operation #mbHitPct mb = @s mbHzD
scoreboard players operation #cmEl tmp = @s mbHzE
scoreboard players operation #mbKB mb = @s mbHzB
scoreboard players operation #mbKBDir mb = @s mbHzKD
scoreboard players operation #mbNoDodge mb = @s mbHzND
scoreboard players operation #mbNoParry mb = @s mbHzNP
scoreboard players operation #mbNoRx mb = @s mbHzNR
scoreboard players operation #mbHitStr mb = @s mbHzStr
scoreboard players set #mbSrc mb 1
function rlk:mboss/hurt
scoreboard players set #mbNoDodge mb 0
scoreboard players set #mbNoParry mb 0
scoreboard players operation #g mb = @s mbHzG
execute if score #g mb matches 1.. run function rlk:mboss/grp_hit
