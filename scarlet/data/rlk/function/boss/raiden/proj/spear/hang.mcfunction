# 떠 있는 창(@s = 몸): 몸을 따라다니며, 한 틱에 20도까지 돌아 플레이어의 가슴을 겨눈다
execute at @s rotated as @s rotated ~ 0 positioned ^3.3 ^3.8 ^0.4 run tp @e[type=minecraft:marker,tag=rlk_rd_pl0,tag=!rlk_rd_pf,limit=1] ~ ~ ~
execute at @s rotated as @s rotated ~ 0 positioned ^-3.3 ^3.8 ^0.4 run tp @e[type=minecraft:marker,tag=rlk_rd_pl1,tag=!rlk_rd_pf,limit=1] ~ ~ ~
execute at @s rotated as @s rotated ~ 0 positioned ^2.1 ^5.3 ^0.4 run tp @e[type=minecraft:marker,tag=rlk_rd_pl2,tag=!rlk_rd_pf,limit=1] ~ ~ ~
execute at @s rotated as @s rotated ~ 0 positioned ^-2.1 ^5.3 ^0.4 run tp @e[type=minecraft:marker,tag=rlk_rd_pl3,tag=!rlk_rd_pf,limit=1] ~ ~ ~
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^6.2 ^0.4 run tp @e[type=minecraft:marker,tag=rlk_rd_pl4,tag=!rlk_rd_pf,limit=1] ~ ~ ~
execute as @e[type=minecraft:marker,tag=rlk_rd_pl,tag=!rlk_rd_pf] at @s positioned ~ ~-1.25 ~ facing entity @e[tag=rlk_body,limit=1] feet positioned as @s positioned ^ ^ ^-0.342 rotated as @s positioned ^ ^ ^-1 facing entity @s feet positioned as @s run tp @s ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_pl0,tag=!rlk_rd_pf,limit=1] run tp @e[tag=rlk_rd_lc0,distance=..6] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_pl1,tag=!rlk_rd_pf,limit=1] run tp @e[tag=rlk_rd_lc1,distance=..6] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_pl2,tag=!rlk_rd_pf,limit=1] run tp @e[tag=rlk_rd_lc2,distance=..6] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_pl3,tag=!rlk_rd_pf,limit=1] run tp @e[tag=rlk_rd_lc3,distance=..6] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_pl4,tag=!rlk_rd_pf,limit=1] run tp @e[tag=rlk_rd_lc4,distance=..6] ~ ~ ~ ~ ~
