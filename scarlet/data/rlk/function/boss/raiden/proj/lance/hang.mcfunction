# 떠 있는 창(@s = 몸): 몸을 따라다니며, 한 틱에 20도까지 돌아 플레이어의 가슴을 겨눈다
execute at @s rotated as @s rotated ~ 0 positioned ^1.15 ^2.35 ^0.1 run tp @e[type=minecraft:marker,tag=rlk_rd_pl0,tag=!rlk_rd_pf,limit=1] ~ ~ ~
execute at @s rotated as @s rotated ~ 0 positioned ^-1.15 ^2.35 ^0.1 run tp @e[type=minecraft:marker,tag=rlk_rd_pl1,tag=!rlk_rd_pf,limit=1] ~ ~ ~
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^2.95 ^-0.1 run tp @e[type=minecraft:marker,tag=rlk_rd_pl2,tag=!rlk_rd_pf,limit=1] ~ ~ ~
execute as @e[type=minecraft:marker,tag=rlk_rd_pl,tag=!rlk_rd_pf] at @s positioned ~ ~-1.25 ~ facing entity @e[tag=rlk_body,limit=1] feet positioned as @s positioned ^ ^ ^-0.342 rotated as @s positioned ^ ^ ^-1 facing entity @s feet positioned as @s run tp @s ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_pl0,tag=!rlk_rd_pf,limit=1] run tp @e[tag=rlk_rd_lc0,distance=..6] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_pl1,tag=!rlk_rd_pf,limit=1] run tp @e[tag=rlk_rd_lc1,distance=..6] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_pl2,tag=!rlk_rd_pf,limit=1] run tp @e[tag=rlk_rd_lc2,distance=..6] ~ ~ ~ ~ ~
