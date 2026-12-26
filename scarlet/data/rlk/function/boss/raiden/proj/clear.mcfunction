# 창과 바닥의 번개를 판정과 그림까지 하나도 남기지 않고 치운다(부르는 이가 누구든, 없을 때 불러도 된다)
kill @e[type=minecraft:marker,tag=rlk_rd_pj]
kill @e[type=minecraft:marker,tag=rlk_rd_ph]
kill @e[tag=rlk_rd_lc]
function rlk:boss/raiden/fx/clear
scoreboard players set #pj rdm 0
scoreboard players set #pr rdm 0
