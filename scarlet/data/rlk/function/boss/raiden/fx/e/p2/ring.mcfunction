# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 퍼지는 고리의 시계: 고리가 있는 동안 틱의 끝에 한 번. 세계가 멈춘 틱에는 쉰다
execute unless entity @e[type=minecraft:item_display,tag=rlk_rd_fr,limit=1] run return 0
execute unless score #btHold cb matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_fr] at @s run function rlk:boss/raiden/fx/e/p2/ring_go
schedule function rlk:boss/raiden/fx/e/p2/ring 1t replace
