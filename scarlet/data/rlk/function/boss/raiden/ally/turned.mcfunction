# #t = 표식 TO 가 보는 쪽에서 그녀가 보는 쪽을 뺀 각도(-180 ~ 179; @s = 표식)
execute store result score #t rdm run data get entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1] Rotation[0]
execute store result score #t2 rdm run data get entity @s Rotation[0]
scoreboard players operation #t rdm -= #t2 rdm
scoreboard players add #t rdm 540
scoreboard players operation #t rdm %= #c360 rdm
scoreboard players remove #t rdm 180
