# 왼쪽 버튼을 누른 틱 (@s = 플레이어; settings/room/p2): 눈을 감싼 인터랙션에 누를 때마다 하나씩 남는다 → #wdCk tmp 5. 스킨 방처럼 누르고 있기를 읽으면(settings/room/hold) 빠르게 이어 누른 것이
# 누르고 있는 것으로 읽힌다. 여기서는 하나하나가 쪽을 넘기고, 누르고 있는 것은 한 번이다
scoreboard players set #wdOk tmp 0
execute as @e[type=minecraft:interaction,tag=rlk_wd_int,limit=1] if data entity @s attack run scoreboard players set #wdOk tmp 1
execute if score #wdOk tmp matches 0 run return 0
execute as @e[type=minecraft:interaction,tag=rlk_wd_int,limit=1] run data remove entity @s attack
scoreboard players set #wdCk tmp 5
