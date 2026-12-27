# 패턴 45 다섯 줄의 별: 40 ~ 47틱
execute if score #pt rdm matches 40 run scoreboard players set #hzEl mb 0
execute if score #pt rdm matches 40 run scoreboard players set #hzKB mb 0
execute if score #pt rdm matches 40 run scoreboard players set #hzNoParry mb 0
execute if score #pt rdm matches 40 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:90,w:24,tell:3,dmg:40}
execute if score #pt rdm matches 40 as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/p3_star
execute if score #pt rdm matches 40 run function rlk:boss/raiden/p/pass/way
execute if score #pt rdm matches 44 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 44 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_star/met/3
execute if score #pt rdm matches 46.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..42 run function rlk:boss/raiden/p/pass/run
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/p3_star/k/40
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/p3_star/k/41
execute at @s if score #pt rdm matches 42 run function rlk:boss/raiden/p/p3_star/k/42
execute at @s if score #pt rdm matches 43 run function rlk:boss/raiden/p/p3_star/k/43
execute at @s if score #pt rdm matches 44 run function rlk:boss/raiden/p/p3_star/k/44
execute if score #pt rdm matches 46 run function rlk:boss/raiden/rig3/volt/v_b/low
execute if score #pt rdm matches 47 run function rlk:boss/raiden/rig3/volt/v_h/high
