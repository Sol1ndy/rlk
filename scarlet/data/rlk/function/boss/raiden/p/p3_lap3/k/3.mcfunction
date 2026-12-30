# 패턴 53 시계 3바퀴: 3틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~115 0 positioned ^ ^ ^2.95 positioned ~ 204.196 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s rotated as @s rotated ~ 0 positioned ^-0.05 ^4.35 ^0.05 rotated ~-6 -61 run function rlk:boss/raiden/fx/e/p3/vortex_own {t:108}
execute at @s rotated as @s rotated ~ 0 positioned ^-1.75 ^2.05 ^0.25 rotated ~57 4 run function rlk:boss/raiden/fx/e/p3/vortex_own {t:108}
execute at @s rotated as @s rotated ~ 0 positioned ^1.8 ^2.05 ^0.25 rotated ~-56 12 run function rlk:boss/raiden/fx/e/p3/vortex_own {t:108}
