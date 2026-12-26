# 패턴 16 빠르게 네 번 베기: 40 ~ 47틱
execute if score #pt rdm matches 40 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 40 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/cuts/met/4
execute if score #pt rdm matches 40 if score #res rdm matches 3 run return run function rlk:boss/raiden/p2/opn/cuts
function rlk:boss/raiden/p2/glide/hold
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/cuts/k/40
execute if score #pt rdm matches 41 as @e[type=minecraft:text_display,tag=rlk_rd_t41] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 43 run function rlk:boss/raiden/rig2/volt/v_g/off
