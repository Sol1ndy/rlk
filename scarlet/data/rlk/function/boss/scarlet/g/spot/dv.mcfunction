# Spot dv (@s = the body): the A8.9 blow into the ground: 3.1 b before the player, on their left (the avatar would hide her straight ahead; the bolt strikes on their right; the caller adds DIVE_UP): there she is low under her hat until the lunge. The first candidate passing mv/ok (MOVE_R 22.5, feet and head
# free) gets the marker rlk_hr_gsp; else the guaranteed fallback 3.1 b from the player toward C (at most 21 b from C), walked toward the axis until mv/ok passes.
kill @e[type=minecraft:marker,tag=rlk_hr_gsp]
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~-28 0 positioned ^ ^ ^3.1 if function rlk:mboss/mv/ok if function rlk:boss/scarlet/core/cam_ok run return run function rlk:boss/scarlet/g/spot/put
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~28 0 positioned ^ ^ ^3.1 if function rlk:mboss/mv/ok if function rlk:boss/scarlet/core/cam_ok run return run function rlk:boss/scarlet/g/spot/put
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~0 0 positioned ^ ^ ^3.1 if function rlk:mboss/mv/ok if function rlk:boss/scarlet/core/cam_ok run return run function rlk:boss/scarlet/g/spot/put
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~-50 0 positioned ^ ^ ^3.1 if function rlk:mboss/mv/ok if function rlk:boss/scarlet/core/cam_ok run return run function rlk:boss/scarlet/g/spot/put
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~50 0 positioned ^ ^ ^3.1 if function rlk:mboss/mv/ok if function rlk:boss/scarlet/core/cam_ok run return run function rlk:boss/scarlet/g/spot/put
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ facing entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1] feet rotated ~ 0 positioned ^ ^ ^3.1 run function rlk:boss/scarlet/g/spot/put
execute as @e[type=minecraft:marker,tag=rlk_hr_gsp,limit=1] at @s unless entity @e[type=minecraft:marker,tag=rlk_mb_arena,distance=..21] at @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1] positioned ~ 201 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^21 run tp @s ~ ~ ~
scoreboard players set #g_c hr 0
execute as @e[type=minecraft:marker,tag=rlk_hr_gsp,limit=1] at @s run function rlk:boss/scarlet/g/spot/clamp
