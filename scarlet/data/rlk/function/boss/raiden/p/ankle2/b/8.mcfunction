# 패턴 62 발목 베기 (두 번): 64 ~ 71틱
execute if score #pt rdm matches 67 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 67 if score #res rdm matches 4 run return run function rlk:boss/raiden/core/opn/ankle2
execute if score #pt rdm matches 67 if score #res rdm matches 5 run return run function rlk:boss/raiden/core/opn/ankle2_long
execute at @s if score #pt rdm matches 64 run function rlk:boss/raiden/p/ankle2/k/64
execute at @s if score #pt rdm matches 65 run function rlk:boss/raiden/p/ankle2/k/65
execute at @s if score #pt rdm matches 66 run function rlk:boss/raiden/p/ankle2/k/66
execute at @s if score #pt rdm matches 67 run function rlk:boss/raiden/p/ankle2/k/67
execute at @s if score #pt rdm matches 68 run function rlk:boss/raiden/p/ankle2/k/68
execute at @s if score #pt rdm matches 69 run function rlk:boss/raiden/p/ankle2/k/69
execute if score #pt rdm matches 70 as @e[type=minecraft:text_display,tag=rlk_rd_t70] run data modify entity @s {} merge from entity @s data.a
