# 패턴 17 사라졌다가 옆에서 세 번: 56 ~ 63틱
execute if score #pt rdm matches 61 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 61 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/blinks/met/3
execute if score #pt rdm matches 61 if score #res rdm matches 3 run return run function rlk:boss/raiden/p2/opn/blinks
execute if score #pt rdm matches ..60 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 61.. run function rlk:boss/raiden/p2/glide/hold
execute at @s if score #pt rdm matches 56 run function rlk:boss/raiden/p/blinks/k/56
execute at @s if score #pt rdm matches 57 run function rlk:boss/raiden/p/blinks/k/57
execute at @s if score #pt rdm matches 58 run function rlk:boss/raiden/p/blinks/k/58
execute at @s if score #pt rdm matches 59 run function rlk:boss/raiden/p/blinks/k/59
execute at @s if score #pt rdm matches 60 run function rlk:boss/raiden/p/blinks/k/60
execute at @s if score #pt rdm matches 61 run function rlk:boss/raiden/p/blinks/k/61
execute at @s if score #pt rdm matches 62 run function rlk:boss/raiden/p/blinks/k/62
execute if score #pt rdm matches 63 as @e[type=minecraft:text_display,tag=rlk_rd_t63] run data modify entity @s {} merge from entity @s data.a
