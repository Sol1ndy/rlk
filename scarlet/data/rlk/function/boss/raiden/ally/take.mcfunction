# 장면 j 가 남긴 그녀를 선 자리에서 이어받는다(@s = 라이덴의 몸). 없으면 새로 세운다
execute unless entity @e[type=minecraft:marker,tag=rlk_st_hr,limit=1] run return run function rlk:boss/raiden/ally/spawn
kill @e[type=minecraft:marker,tag=rlk_rd_al,limit=1]
execute as @e[type=minecraft:marker,tag=rlk_st_hr,limit=1] at @s run function rlk:boss/raiden/ally/own
