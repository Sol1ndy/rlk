# 패턴 49 소용돌이로 던진 칼 (반대로): 1틱
execute at @s rotated as @s rotated ~ 0 positioned ^-1.5 ^2.4 ^1.7 rotated ~41 0 run function rlk:boss/raiden/fx/p3/vortex {t:17}
tag @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=!rlk_rd_go] add rlk_rd_go
execute at @s rotated as @s rotated ~ 0 positioned ^-1.5 ^2.4 ^1.7 run function rlk:boss/raiden/fx/snd/p3/vortex_open
