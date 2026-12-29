# 패턴 4 파고들어 세 번, 옆에서 한 번: 48 ~ 55틱
execute if score #pt rdm matches 48 run scoreboard players set #left rdm 4
execute if score #pt rdm matches 53 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 53 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/flash/met/4
execute if score #pt rdm matches 53 if score #res rdm matches 3 run return run function rlk:boss/raiden/core/opn/flash
execute if score #pt rdm matches ..51 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 48 run function rlk:boss/raiden/p/flash/k/48
execute at @s if score #pt rdm matches 49 run function rlk:boss/raiden/p/flash/k/49
execute at @s if score #pt rdm matches 50 run function rlk:boss/raiden/p/flash/k/50
execute at @s if score #pt rdm matches 51 run function rlk:boss/raiden/p/flash/k/51
execute at @s if score #pt rdm matches 52 run function rlk:boss/raiden/p/flash/k/52
execute at @s if score #pt rdm matches 53 run function rlk:boss/raiden/p/flash/k/53
execute at @s if score #pt rdm matches 54 run function rlk:boss/raiden/p/flash/k/54
