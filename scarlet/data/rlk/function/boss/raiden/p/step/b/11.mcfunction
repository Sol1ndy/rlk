# 패턴 1 큰 걸음 베기: 88 ~ 95틱
execute if score #pt rdm matches 93 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 93 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/step/met/3
execute if score #pt rdm matches 93 if score #res rdm matches 3 if score #pf rdm matches 3.. run return run function rlk:boss/raiden/core/opn/step
execute if score #pt rdm matches 93 if score #res rdm matches 3 run return run function rlk:boss/raiden/core/flinch
execute if score #pt rdm matches ..90 run function rlk:boss/raiden/core/go/lunge
execute at @s if score #pt rdm matches 88 run function rlk:boss/raiden/p/step/k/88
execute at @s if score #pt rdm matches 89 run function rlk:boss/raiden/p/step/k/89
execute at @s if score #pt rdm matches 90 run function rlk:boss/raiden/p/step/k/90
execute at @s if score #pt rdm matches 91 run function rlk:boss/raiden/p/step/k/91
execute at @s if score #pt rdm matches 92 run function rlk:boss/raiden/p/step/k/92
execute at @s if score #pt rdm matches 93 run function rlk:boss/raiden/p/step/k/93
execute if score #pt rdm matches 94 as @e[type=minecraft:text_display,tag=rlk_rd_t94] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 95 at @s rotated as @s rotated ~ 0 positioned ^1.48 ^0 ^3.4 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
