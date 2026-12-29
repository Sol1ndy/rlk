# 패턴 45 다섯 줄의 별: 56 ~ 63틱
execute if score #pt rdm matches 56 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 56 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_star/met/4
execute if score #pt rdm matches 63 run scoreboard players set #hzEl mb 0
execute if score #pt rdm matches 63 run scoreboard players set #hzKB mb 0
execute if score #pt rdm matches 63 run scoreboard players set #hzNoParry mb 0
execute if score #pt rdm matches 63 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:90,w:24,tell:3,dmg:38}
execute if score #pt rdm matches 63 as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/p3_star
execute if score #pt rdm matches 63 run function rlk:boss/raiden/p/pass/way
execute if score #pt rdm matches 58..62 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 63 run function rlk:boss/raiden/p/pass/run
execute at @s if score #pt rdm matches 56 run function rlk:boss/raiden/p/p3_star/k/56
execute at @s if score #pt rdm matches 58 run function rlk:boss/raiden/p/p3_star/k/58
execute at @s if score #pt rdm matches 59 run function rlk:boss/raiden/p/p3_star/k/59
execute at @s if score #pt rdm matches 62 run function rlk:boss/raiden/p/p3_star/k/62
execute at @s if score #pt rdm matches 63 run function rlk:boss/raiden/p/p3_star/k/63
