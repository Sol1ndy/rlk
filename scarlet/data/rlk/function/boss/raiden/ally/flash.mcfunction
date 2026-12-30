# 꽃잎으로 TO 의 자리에 옮겨 선다: 있던 자리와 선 자리에 꽃잎이 진다
execute unless score #alSt rdm matches 5 as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] at @s run function rlk:boss/raiden/ally/petals
execute as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/raiden/ally/flash_to
