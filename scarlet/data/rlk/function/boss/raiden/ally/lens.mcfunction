# 표식 TO 가 아바타와 카메라의 사이에 있는가 -> 1, 아니면 실패
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^ ^ ^-1.2 if entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1,distance=..0.95] run return 1
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^ ^ ^-2.2 if entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1,distance=..0.95] run return 1
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^ ^ ^-3.2 if entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1,distance=..0.95] run return 1
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^ ^ ^-4.2 if entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1,distance=..0.95] run return 1
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^ ^ ^-5 if entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1,distance=..0.95] run return 1
return fail
