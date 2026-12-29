# 패턴 51 사라지는 박자 1: 56 ~ 63틱
execute if score #pt rdm matches 57 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 57 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_fade1/met/5
execute if score #pt rdm matches 57 if score #res rdm matches 2..3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 57 run scoreboard players set #parF cb 0
execute at @s if score #pt rdm matches 56 run function rlk:boss/raiden/p/p3_fade1/k/56
execute if score #pt rdm matches 57 as @e[type=minecraft:text_display,tag=rlk_rd_t57] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 58 at @s rotated as @s rotated ~ 0 positioned ^-0.11 ^0 ^3.8 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #pt rdm matches 59 run function rlk:boss/raiden/rig3/volt/v_b/low
execute if score #pt rdm matches 60 if score #rok rdm matches 5.. run function rlk:boss/raiden/p/p3_fade1/hang
execute if score #pt rdm matches 62 run function rlk:boss/raiden/rig3/volt/v_b/off
execute if score #pt rdm matches 63 if score #res rdm matches 2..3 if score #rok rdm matches ..4 run function rlk:boss/raiden/fade/next
