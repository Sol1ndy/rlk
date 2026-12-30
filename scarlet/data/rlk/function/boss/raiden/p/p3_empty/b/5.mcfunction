# 패턴 33 칼과 빈손: 40 ~ 47틱
execute if score #pt rdm matches 43 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 43 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_empty/met/3
execute if score #pt rdm matches 46 run scoreboard players set #left rdm 9
execute if score #pt rdm matches 43.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..41 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 46.. run function rlk:boss/raiden/core/rim/last
execute if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_a3] run function rlk:boss/raiden/ally/veil
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/p3_empty/k/40
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/p3_empty/k/41
execute at @s if score #pt rdm matches 42 run function rlk:boss/raiden/p/p3_empty/k/42
execute at @s if score #pt rdm matches 43 run function rlk:boss/raiden/p/p3_empty/k/43
execute at @s if score #pt rdm matches 44 run function rlk:boss/raiden/p/p3_empty/k/44
execute at @s if score #pt rdm matches 45 run function rlk:boss/raiden/p/p3_empty/k/45
