# {x,z} 아바타를 안으로 0.05칸 민다. 거리의 규칙의 걸음(core/sep/step)과 같고, 라이덴이 설 수 있는 곳인지는 묻지 않는다: 플레이어는 그보다 밖(경기장의 끝)에서도 시계를 시작할 수 있고, 거기서도 가운데로 와야 한다
scoreboard players set #pkbBlocked tmp 0
$execute at 524c4b50-4d52-4947-8000-000000000030 positioned ~$(x) ~ ~$(z) run function rlk:player/knockback/check
execute if score #pkbBlocked tmp matches 1 run return 0
$execute at 524c4b50-4d52-4947-8000-000000000030 run tp 524c4b50-4d52-4947-8000-000000000030 ~$(x) ~ ~$(z)
scoreboard players add #bx_d rdm 50
scoreboard players remove #bx_p rdm 50
$execute if score #bx_p rdm matches 1.. run function rlk:boss/raiden/clock/step {x:$(x),z:$(z)}
