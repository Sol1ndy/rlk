# 패턴 16 빠르게 네 번 베기: 40 ~ 47틱
execute if score #pt rdm matches 46 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 46 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/cuts/met/4
execute if score #pt rdm matches 46 if score #res rdm matches 3 run return run function rlk:boss/raiden/p2/opn/cuts
execute if score #pt rdm matches 40 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 40 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 41..45 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 46.. run function rlk:boss/raiden/p2/glide/hold
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/cuts/k/41
execute at @s if score #pt rdm matches 42 run function rlk:boss/raiden/p/cuts/k/42
execute at @s if score #pt rdm matches 43 run function rlk:boss/raiden/p/cuts/k/43
execute at @s if score #pt rdm matches 44 run function rlk:boss/raiden/p/cuts/k/44
execute at @s if score #pt rdm matches 45 run function rlk:boss/raiden/p/cuts/k/45
execute at @s if score #pt rdm matches 46 run function rlk:boss/raiden/p/cuts/k/46
execute if score #pt rdm matches 47 as @e[type=minecraft:text_display,tag=rlk_rd_t47] run data modify entity @s {} merge from entity @s data.a
