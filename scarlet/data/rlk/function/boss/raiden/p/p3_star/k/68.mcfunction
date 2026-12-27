# 패턴 45 다섯 줄의 별: 68틱
function rlk:boss/raiden/p/p3_star/lock
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^0.25 ^1.3 ^0.61 run function rlk:boss/raiden/fx/p/star_v
