# 패턴 49 소용돌이로 던진 칼 (반대로): 21틱
data merge entity @e[type=minecraft:item_display,tag=rlk_rd_tb,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{scale:[2.6f,2.6f,2.6f]}}
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzNoParry mb 0
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^ ^ ^-0.85 run function rlk:mboss/hz/disc {r:22,tell:1,dmg:38}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/p3_gate_b
function rlk:boss/raiden/ally/again
