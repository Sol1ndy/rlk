# @s = 번개의 머리, 맞을 자리의 바닥
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 1
scoreboard players set #hzNoParry mb 1
execute if entity @s[tag=rlk_rd_pg1] run scoreboard players operation #hzGrp mb = #pg1 rdm
execute if entity @s[tag=rlk_rd_pg2] run scoreboard players operation #hzGrp mb = #pg2 rdm
function rlk:mboss/hz/disc {r:6,tell:1,dmg:47}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/proj/hz/wave
