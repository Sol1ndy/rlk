# 가운데의 표식: 플레이어의 자리, 경기장의 끝이면 고리가 들어가도록 안쪽으로
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_ring","rlk_room","rlk_mb_aux"]}
execute as @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] at @s unless entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1,distance=..21.6] facing entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1] feet rotated ~ 0 run tp @s ^ ^ ^2
execute as @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] at @s unless entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1,distance=..21.6] facing entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1] feet rotated ~ 0 run tp @s ^ ^ ^1
execute as @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] at @s unless entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1,distance=..21.6] facing entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1] feet rotated ~ 0 run tp @s ^ ^ ^0.5
execute as @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] at @s unless entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1,distance=..21.6] facing entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1] feet rotated ~ 0 run tp @s ^ ^ ^0.5
execute as @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] at @s unless entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1,distance=..21.6] facing entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1] feet rotated ~ 0 run tp @s ^ ^ ^0.5
# 고리의 앞은 카메라가 보는 쪽이다
execute as @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] at @s rotated as @a[tag=player,limit=1] run tp @s ~ ~ ~ ~ 0
