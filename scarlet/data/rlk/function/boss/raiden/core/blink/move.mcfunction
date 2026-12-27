# 몸이 새 자리로 가 아바타를 본다(@s = 몸). 거리는 처음부터 다시 잰다
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ ~
kill @e[type=minecraft:marker,tag=rlk_rd_bk]
scoreboard players set #dc rdm -2
execute at @s if score #ph rdm matches ..2 run function rlk:boss/raiden/rig/follow_now
execute at @s if score #ph rdm matches 4 run function rlk:boss/raiden/rig2/follow_now
execute at @s if score #ph rdm matches 6..9 run function rlk:boss/raiden/rig3/follow_now
execute if score #bkP rdm matches -2 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost3/in
execute if score #bkP rdm matches -2 at @s rotated as @s rotated ~ 0 positioned ^0 ^2.6 ^-0.45 run function rlk:boss/raiden/fx/p/burst {r:12}
execute if score #bkP rdm matches -1 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost2/in
execute if score #bkP rdm matches -1 at @s rotated as @s rotated ~ 0 positioned ^0 ^0.85 ^0 run function rlk:boss/raiden/ghost/in/guard
execute if score #bkP rdm matches 0 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost/in/guard
execute if score #bkP rdm matches 1 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost/in/low
execute if score #bkP rdm matches 2 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost/in/dash
execute if score #bkP rdm matches 3 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost/in/air
