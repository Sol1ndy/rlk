# 패턴 4 파고들어 세 번, 옆에서 한 번: 40 ~ 47틱
execute if score #pt rdm matches 40 run scoreboard players set #left rdm 4
execute if score #pt rdm matches 45 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 45 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/flash/met/4
execute if score #pt rdm matches 45 if score #res rdm matches 3 run return run function rlk:boss/raiden/core/opn/flash
execute if score #pt rdm matches ..43 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/flash/k/40
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/flash/k/41
execute at @s if score #pt rdm matches 42 run function rlk:boss/raiden/p/flash/k/42
execute at @s if score #pt rdm matches 43 run function rlk:boss/raiden/p/flash/k/43
execute at @s if score #pt rdm matches 44 run function rlk:boss/raiden/p/flash/k/44
execute at @s if score #pt rdm matches 45 run function rlk:boss/raiden/p/flash/k/45
execute at @s if score #pt rdm matches 46 run function rlk:boss/raiden/p/flash/k/46
