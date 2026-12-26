# 패턴 5 지나가며 베기 세 번: 24 ~ 31틱
execute if score #pt rdm matches 25 run scoreboard players set #to rdm 0
execute if score #pt rdm matches 25 run scoreboard players set #left rdm 4
execute if score #pt rdm matches 29 run scoreboard players set #hzEl mb 0
execute if score #pt rdm matches 29 run scoreboard players set #hzKB mb 0
execute if score #pt rdm matches 29 run scoreboard players set #hzNoParry mb 0
execute if score #pt rdm matches 29 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:90,w:24,tell:3,dmg:40}
execute if score #pt rdm matches 29 as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/pass
execute if score #pt rdm matches 29 run function rlk:boss/raiden/p/pass/way
execute if score #pt rdm matches ..28 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 25..28 run function rlk:boss/raiden/p/pass/in
execute if score #pt rdm matches 29.. run function rlk:boss/raiden/p/pass/run
execute if score #pt rdm matches 24 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 25 run function rlk:boss/raiden/p/pass/k/25
execute if score #pt rdm matches 28 at @s rotated as @s rotated ~ 0 positioned ^-0.13 ^0 ^0.35 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute at @s if score #pt rdm matches 29 run function rlk:boss/raiden/p/pass/k/29
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/pass/k/30
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/pass/k/31
