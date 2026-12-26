# 창이 흩어진다(@s = 창)
execute at @s run function rlk:boss/raiden/fx/p/lance_hit
execute at @s run kill @e[tag=rlk_rd_lc,distance=..0.3]
kill @s
