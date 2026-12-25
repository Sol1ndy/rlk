# 다 넘겼다 (settings/room/slide): 표시의 자리표는 마지막 틱의 표가 바꾸어 달았다. 새 가운데는 쉬는 자세다
scoreboard players set #wdSl tmp 0
scoreboard players set #wdYaw tmp 0
scoreboard players set #wdPch tmp 0
scoreboard players set #wdYw tmp 0
scoreboard players set #wdPw tmp 0
scoreboard players set #wdVy tmp 0
scoreboard players set #wdVp tmp 0
execute if score #wdQ tmp matches 1 run function rlk:settings/room/go {d:1}
execute if score #wdQ tmp matches -1 run function rlk:settings/room/go {d:-1}
