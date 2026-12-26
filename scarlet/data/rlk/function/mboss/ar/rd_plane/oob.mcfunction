# @s = rlk_body, at @s. Inside = feet in y 198..236 (the volume box taken at the body's own x/z) and within
# 26.5 b of the axis of rd_plane; else back to the arrival spot.
execute if entity @s[y=198,dy=38] positioned 280 ~ 440 if entity @s[distance=..26.5] run return 0
execute as @a[tag=player,limit=1] run function rlk:mboss/ar/rd_plane/tp_in
