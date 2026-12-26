# 경기장의 끝을 따라 걷는 걸음(@s = 몸, 여기 = 몸, 방향 = 가려던 쪽). 아바타가 가깝거나 곧은 걸음이 안 막히면 아무것도 하지 않는다(실패를 돌려준다)
execute if score #gone rdm matches 1 run return fail
execute if entity @e[tag=rlk_body,limit=1,distance=..2.81] run return fail
execute positioned ^ ^ ^0.55 if function rlk:mboss/mv/ok run return fail
execute if score #left rdm matches 2.. run scoreboard players remove #left rdm 1
scoreboard players set #dc rdm -2
execute positioned ^ ^ ^0.5 facing entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1] feet rotated ~ 0 positioned ^ ^ ^0.2 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
execute positioned ^ ^ ^0.5 facing entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1] feet rotated ~ 0 positioned ^ ^ ^0.4 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
return 1
