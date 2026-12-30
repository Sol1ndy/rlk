# 겨눔이 잠길 때까지(@s = 몸): 플레이어를 따라간다. 방향은 열릴 때의 것 그대로다
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^ ^ ^0.85 run tp @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] positioned ^ ^ ^3.4 positioned ~ 202.5 ~ rotated ~180 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_h1] ~ ~ ~ ~ ~
