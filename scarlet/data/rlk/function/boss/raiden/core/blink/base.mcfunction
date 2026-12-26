# 표식이 화면의 #bkA 쪽을 본다
scoreboard players operation #t rdm += #bkA rdm
execute store result entity @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] Rotation[0] float 1 run scoreboard players get #t rdm
