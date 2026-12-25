# 누르고 있기를 읽을 수 없는 세계(#wdFb 1)의 좌클릭 (@s = 플레이어; settings/room/p2): 눈을 감싼 인터랙션에 남는 한 번씩의 클릭. 스킨은 한 번 누르면 잡고, 또 누르면 놓는다
scoreboard players set #wdOk tmp 0
execute as @e[type=minecraft:interaction,tag=rlk_wd_int,limit=1] if data entity @s attack run scoreboard players set #wdOk tmp 1
execute if score #wdOk tmp matches 1 as @e[type=minecraft:interaction,tag=rlk_wd_int,limit=1] run data remove entity @s attack
execute if score #wdOk tmp matches 1 if score #wdG tmp matches 1 run return run scoreboard players set #wdG tmp 0
execute if score #wdOk tmp matches 1 run scoreboard players set #wdSt tmp 1
execute if score #wdG tmp matches 1 run scoreboard players set #wdSt tmp 1
