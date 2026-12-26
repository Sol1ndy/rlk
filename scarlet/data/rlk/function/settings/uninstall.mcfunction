# 설정 치우기 (rlk:uninstall 이 player/death/uninstall 보다 먼저)
execute as @a[tag=player] if score @s dthP matches 5.. at @s run function rlk:settings/room/finish
title @a[tag=player] clear
kill @e[tag=rlk_wd]
execute if score #setQ tmp matches 1.. if score #setWas tmp matches 1 run gamerule send_command_feedback true
scoreboard players set #setQ tmp 0
scoreboard objectives remove rlkSet
scoreboard objectives remove rlkKeep
data remove storage rlk:skin ret
data remove storage rlk:skin v
data remove storage rlk:skin lv
data remove storage rlk:skin k
