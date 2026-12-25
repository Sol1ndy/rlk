# 건너뛰기로 한 틱: 두 사람의 조각이 다음 틱(seq/<이름>/skip)에 새 자리로 미끄러지지 않고 바로 서게 한다. 클라이언트는 이미 받아 둔 시간으로 움직이므로 한 틱 먼저 보낸다.
scoreboard players set #skp hr 0
scoreboard players set #sq_skd hr 1
execute as @e[type=minecraft:item_display,tag=rlk_hr_part] run data merge entity @s {teleport_duration:0}
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {teleport_duration:0}
