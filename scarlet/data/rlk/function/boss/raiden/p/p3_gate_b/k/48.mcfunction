# 패턴 49 소용돌이로 던진 칼 (반대로): 48틱
execute if score #alG rdm matches 0 run kill @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1]
execute if score #alG rdm matches 0 run kill @e[type=minecraft:item_display,tag=rlk_rd_tb]
execute if score #alG rdm matches 1 run kill @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1]
execute if score #alG rdm matches 1 run kill @e[type=minecraft:item_display,tag=rlk_rd_tb]
scoreboard players set #bs rdm 1
scoreboard players set #bkI rdm 0
scoreboard players set #bkP rdm -2
scoreboard players set #bkE rdm 0
scoreboard players set #bkL rdm 5
scoreboard players set #inv rdm 0
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost3/out
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^2.6 ^-0.45 run function rlk:boss/raiden/fx/p/burst {r:12}
execute if score #alG rdm matches 1 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~ 0 rotated ~-25 0 positioned ^ ^ ^2.6 if function rlk:mboss/mv/ok run scoreboard players set #bkI rdm 3
function rlk:boss/raiden/core/blink/go
