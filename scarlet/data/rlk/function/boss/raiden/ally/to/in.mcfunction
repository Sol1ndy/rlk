# 꽃잎에서 내려선다(@s = 표식): TO 의 자리에
scoreboard players set #alSt rdm 7
scoreboard players set #alW rdm 0
scoreboard players set #alL rdm 0
execute at @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1] run tp @s ~ ~ ~ ~ 0
function rlk:boss/raiden/ally/sync
function rlk:boss/raiden/ally/show
function rlk:boss/scarlet/rig/play/al_in
execute at @s run function rlk:boss/raiden/ally/petals
