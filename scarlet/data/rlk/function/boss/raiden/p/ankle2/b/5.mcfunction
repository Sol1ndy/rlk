# 패턴 62 발목 베기 (두 번): 40 ~ 47틱
execute if score #pt rdm matches 47 run scoreboard players set #left rdm 7
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 47 run function rlk:boss/raiden/core/go/last
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/ankle2/k/40
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/ankle2/k/41
execute if score #pt rdm matches 42 as @e[type=minecraft:text_display,tag=rlk_rd_t42] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 46 run function rlk:boss/raiden/core/dist
