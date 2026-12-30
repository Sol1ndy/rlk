# 패턴 49 소용돌이로 던진 칼 (반대로): 15틱
data merge entity @e[type=minecraft:item_display,tag=rlk_rd_tb,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{scale:[0.3f,0.3f,0.3f]}}
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] positioned ^ ^ ^3.4 positioned ~ 202.5 ~ rotated ~180 0 positioned ^ ^ ^0.7 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] positioned ^ ^ ^3.4 positioned ~ 202.5 ~ rotated ~180 0 positioned ^ ^ ^0.7 run function rlk:boss/scarlet/fx/snd/parry_cue
