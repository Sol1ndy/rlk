# 시계 3바퀴의 제 몫(@s = 라이덴의 몸, 바퀴의 0틱)
scoreboard players set #alSt rdm 10
scoreboard players set #alG rdm 1
execute as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/scarlet/rig/play/al_lap3
