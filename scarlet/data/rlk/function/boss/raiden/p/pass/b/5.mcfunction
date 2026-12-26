# 패턴 5 지나가며 베기 세 번: 40 ~ 47틱
execute if score #pt rdm matches 41 run scoreboard players set #to rdm 0
execute if score #pt rdm matches 41 run scoreboard players set #left rdm 4
execute if score #pt rdm matches 45 run scoreboard players set #hzEl mb 0
execute if score #pt rdm matches 45 run scoreboard players set #hzKB mb 3
execute if score #pt rdm matches 45 run scoreboard players set #hzNoParry mb 0
execute if score #pt rdm matches 45 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:90,w:24,tell:3,dmg:40}
execute if score #pt rdm matches 45 as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/pass
execute if score #pt rdm matches 45 run function rlk:boss/raiden/p/pass/way
execute if score #pt rdm matches ..44 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 41..44 run function rlk:boss/raiden/p/pass/in
execute if score #pt rdm matches 45.. run function rlk:boss/raiden/p/pass/run
execute if score #pt rdm matches 40 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/pass/k/41
execute if score #pt rdm matches 42 at @s rotated as @s rotated ~ 0 positioned ^-2.43 ^0 ^-0.59 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #pt rdm matches 44 at @s rotated as @s rotated ~ 0 positioned ^0.13 ^0 ^0.35 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute at @s if score #pt rdm matches 45 run function rlk:boss/raiden/p/pass/k/45
execute at @s if score #pt rdm matches 46 run function rlk:boss/raiden/p/pass/k/46
execute at @s if score #pt rdm matches 47 run function rlk:boss/raiden/p/pass/k/47
