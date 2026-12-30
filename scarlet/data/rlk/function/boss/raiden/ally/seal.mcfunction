# 검기를 받치고 있다(@s = 라이덴의 몸, 패턴의 0틱)
scoreboard players set #alSt rdm 9
scoreboard players set #alG rdm 0
scoreboard players set #alL rdm 0
execute as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/raiden/ally/show
execute as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/scarlet/rig/play/al_seal
