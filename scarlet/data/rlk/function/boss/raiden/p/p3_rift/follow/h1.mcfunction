# 겨눔이 잠길 때까지(@s = 몸): 플레이어를 따라간다. 방향은 열릴 때의 것 그대로다
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run tp @e[type=minecraft:marker,tag=rlk_rd_rf_h1,limit=1] ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h1,limit=1] positioned ^ ^ ^3.1 positioned ~ 203.4 ~ rotated ~180 23 run tp @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_rf_h1] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h1,limit=1] positioned ^ ^ ^3.1 positioned ~ 203.4 ~ rotated ~180 23 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_h1] ~ ~ ~ ~ ~
