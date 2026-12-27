# 패턴 45 다섯 줄의 별: 48 ~ 55틱
execute if score #pt rdm matches 52 run scoreboard players set #hzEl mb 0
execute if score #pt rdm matches 52 run scoreboard players set #hzKB mb 0
execute if score #pt rdm matches 52 run scoreboard players set #hzNoParry mb 0
execute if score #pt rdm matches 52 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:90,w:24,tell:3,dmg:40}
execute if score #pt rdm matches 52 as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/p3_star
execute if score #pt rdm matches 52 run function rlk:boss/raiden/p/pass/way
execute if score #pt rdm matches ..51 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 52..54 run function rlk:boss/raiden/p/pass/run
execute at @s if score #pt rdm matches 48 run function rlk:boss/raiden/p/p3_star/k/48
execute at @s if score #pt rdm matches 51 run function rlk:boss/raiden/p/p3_star/k/51
execute at @s if score #pt rdm matches 52 run function rlk:boss/raiden/p/p3_star/k/52
execute at @s if score #pt rdm matches 53 run function rlk:boss/raiden/p/p3_star/k/53
execute at @s if score #pt rdm matches 54 run function rlk:boss/raiden/p/p3_star/k/54
execute at @s if score #pt rdm matches 55 run function rlk:boss/raiden/p/p3_star/k/55
