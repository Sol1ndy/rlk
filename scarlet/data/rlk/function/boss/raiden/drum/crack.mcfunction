# 터진 북의 번개(@s = 몸). 막아서 터뜨렸으면 표식이 이미 서 있고, 때려서 터뜨렸으면 여기서 세웠다가 치운다
execute unless entity @e[type=minecraft:marker,tag=rlk_rd_dr,limit=1] run function rlk:boss/raiden/drum/crack_at
execute at @e[type=minecraft:marker,tag=rlk_rd_dr,limit=1] run function rlk:boss/raiden/fx/p2/crack
kill @e[type=minecraft:marker,tag=rlk_rd_drx]
