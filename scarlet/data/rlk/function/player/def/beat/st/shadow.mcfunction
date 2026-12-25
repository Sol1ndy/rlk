# @s = 홍련의 그림자(리그의 도우미 디스플레이): 걸음의 길이만
execute if score #sU cb = #sT cb run return 0
execute store result entity @s teleport_duration int 1 run scoreboard players get #sU cb
tag @s add rlk_bt_st
