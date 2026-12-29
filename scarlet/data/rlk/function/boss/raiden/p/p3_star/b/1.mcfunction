# 패턴 45 다섯 줄의 별: 8 ~ 15틱
execute if score #pt rdm matches 13 run scoreboard players set #hzEl mb 0
execute if score #pt rdm matches 13 run scoreboard players set #hzKB mb 0
execute if score #pt rdm matches 13 run scoreboard players set #hzNoParry mb 0
execute if score #pt rdm matches 13 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:90,w:24,tell:3,dmg:38}
execute if score #pt rdm matches 13 as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/p3_star
execute if score #pt rdm matches 13 run function rlk:boss/raiden/p/pass/way
execute if score #pt rdm matches ..12 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 13.. run function rlk:boss/raiden/p/pass/run
execute at @s if score #pt rdm matches 8 run function rlk:boss/raiden/p/p3_star/k/8
execute at @s if score #pt rdm matches 9 run function rlk:boss/raiden/p/p3_star/k/9
execute at @s if score #pt rdm matches 12 run function rlk:boss/raiden/p/p3_star/k/12
execute at @s if score #pt rdm matches 13 run function rlk:boss/raiden/p/p3_star/k/13
execute at @s if score #pt rdm matches 14 run function rlk:boss/raiden/p/p3_star/k/14
execute at @s if score #pt rdm matches 15 run function rlk:boss/raiden/p/p3_star/k/15
