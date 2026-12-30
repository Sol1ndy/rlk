# 3째로 열리는 소용돌이: 뒤의 3번 자리부터 시계 방향으로
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~165 0 positioned ^ ^ ^3.4 positioned ~ 204.576 ~ rotated ~180 36 run function rlk:boss/raiden/fx/p3/ring {i:5}
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~165 0 positioned ^ ^ ^3.4 positioned ~ 204.576 ~ rotated ~180 36 run function rlk:boss/raiden/fx/snd/p3/ring_open
execute at @s rotated as @s rotated ~ 0 positioned ^-0.05 ^4.35 ^0.05 rotated ~-6 -61 run function rlk:boss/raiden/fx/e/p3/vortex_own {t:34}
execute at @s rotated as @s rotated ~ 0 positioned ^-1.75 ^2.05 ^0.25 rotated ~57 4 run function rlk:boss/raiden/fx/e/p3/vortex_own {t:34}
execute at @s rotated as @s rotated ~ 0 positioned ^1.8 ^2.05 ^0.25 rotated ~-56 12 run function rlk:boss/raiden/fx/e/p3/vortex_own {t:34}
