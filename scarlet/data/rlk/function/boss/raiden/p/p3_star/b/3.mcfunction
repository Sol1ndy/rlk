# 패턴 45 다섯 줄의 별: 24 ~ 31틱
execute if score #pt rdm matches 27 run scoreboard players set #hzEl mb 0
execute if score #pt rdm matches 27 run scoreboard players set #hzKB mb 0
execute if score #pt rdm matches 27 run scoreboard players set #hzNoParry mb 0
execute if score #pt rdm matches 27 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:90,w:24,tell:3,dmg:38}
execute if score #pt rdm matches 27 as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/p3_star
execute if score #pt rdm matches 27 run function rlk:boss/raiden/p/pass/way
execute if score #pt rdm matches 31 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 31 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_star/met/2
execute if score #pt rdm matches ..26 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 27..29 run function rlk:boss/raiden/p/pass/run
execute at @s if score #pt rdm matches 26 run function rlk:boss/raiden/p/p3_star/k/26
execute at @s if score #pt rdm matches 27 run function rlk:boss/raiden/p/p3_star/k/27
execute at @s if score #pt rdm matches 28 run function rlk:boss/raiden/p/p3_star/k/28
execute at @s if score #pt rdm matches 29 run function rlk:boss/raiden/p/p3_star/k/29
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/p3_star/k/30
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/p3_star/k/31
