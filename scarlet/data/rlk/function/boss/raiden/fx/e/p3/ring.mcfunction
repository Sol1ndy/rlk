# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 시계의 소용돌이들의 한 틱. #rdfP = 도는 각도의 차례(BEAT3 틱에 하나)
scoreboard players add #rdfQ tmp 1
execute if score #rdfQ tmp matches 16.. run function rlk:boss/raiden/fx/e/p3/ring_turn
execute as @e[type=minecraft:item_display,tag=rlk_rd_rg,scores={rdm=1..}] run function rlk:boss/raiden/fx/e/p3/ring_step
