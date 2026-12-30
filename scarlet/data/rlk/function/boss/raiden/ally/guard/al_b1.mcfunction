# 옆에서 온 창을 막는다(@s = 라이덴의 몸, 타의 8틱 앞): 그사이 끊겼으면 창도 나오지 않는다
execute unless score #alSt rdm matches 3 run scoreboard players set #alG rdm 0
execute if score #alG rdm matches 1 run scoreboard players set #alC rdm 0
execute if score #alG rdm matches 1 as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/scarlet/rig/play/al_b1
