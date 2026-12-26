# {x,z} 아바타를 0.05칸 밀어낸다. 막혔거나 경기장 밖이면 여기서 끝난다
scoreboard players set #pkbBlocked tmp 0
$execute at 524c4b50-4d52-4947-8000-000000000030 positioned ~$(x) ~ ~$(z) run function rlk:player/knockback/check
execute if score #pkbBlocked tmp matches 1 run return 0
$execute at 524c4b50-4d52-4947-8000-000000000030 positioned ~$(x) ~ ~$(z) positioned ~ 201 ~ unless function rlk:mboss/mv/ok run return 0
$execute at 524c4b50-4d52-4947-8000-000000000030 run tp 524c4b50-4d52-4947-8000-000000000030 ~$(x) ~ ~$(z)
scoreboard players add #bx_d rdm 50
scoreboard players remove #bx_p rdm 50
$execute if score #bx_p rdm matches 1.. run function rlk:boss/raiden/core/sep/step {x:$(x),z:$(z)}
