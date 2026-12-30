# 패턴 49 소용돌이로 던진 칼 (반대로): 32틱
execute if score #alG rdm matches 0 run data merge entity @e[type=minecraft:item_display,tag=rlk_rd_tb,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{scale:[1.3f,1.3f,1.3f]}}
execute if score #alG rdm matches 1 run data merge entity @e[type=minecraft:item_display,tag=rlk_rd_tb,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{scale:[0.5f,0.5f,0.5f]}}
