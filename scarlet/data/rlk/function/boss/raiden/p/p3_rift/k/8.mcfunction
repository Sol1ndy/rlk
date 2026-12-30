# 패턴 35 소용돌이의 손: 8틱
function rlk:boss/raiden/p/p3_rift/open/h1
function rlk:boss/raiden/p/p3_rift/show/h1
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h1,limit=1] positioned ^ ^ ^3.1 positioned ~ 203.4 ~ rotated ~180 23 run function rlk:boss/raiden/fx/snd/p3/vortex_open
execute at @s rotated as @s rotated ~ 0 positioned ^1.8 ^2.05 ^0.25 rotated ~-56 12 run function rlk:boss/raiden/fx/p3/vortex {t:20}
function rlk:boss/raiden/rig3/volt/v_b/off
