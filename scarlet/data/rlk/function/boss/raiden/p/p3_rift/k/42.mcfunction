# 패턴 35 소용돌이의 손: 42틱
function rlk:boss/raiden/p/p3_rift/open/h4r
function rlk:boss/raiden/p/p3_rift/open/h4l
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h4r,limit=1] positioned ^ ^ ^1.6 unless entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1,distance=..25.3] run function rlk:boss/raiden/p/p3_rift/along
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h4l,limit=1] positioned ^ ^ ^1.6 unless entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1,distance=..25.3] run function rlk:boss/raiden/p/p3_rift/along
function rlk:boss/raiden/p/p3_rift/show/h4r
function rlk:boss/raiden/p/p3_rift/show/h4l
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h4r,limit=1] positioned ^ ^ ^1.6 positioned ~ 202.3 ~ rotated ~180 7 run function rlk:boss/raiden/fx/snd/p3/vortex_open
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h4r,limit=1] positioned ^ ^ ^1.6 positioned ~ 202.3 ~ rotated ~180 7 run function rlk:boss/raiden/fx/p/star_v
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h4l,limit=1] positioned ^ ^ ^1.6 positioned ~ 202.3 ~ rotated ~180 7 run function rlk:boss/raiden/fx/p/star_v
function rlk:boss/raiden/rig3/outline {c:15311103,t:8}
