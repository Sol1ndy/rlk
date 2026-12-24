# 포인터가 버튼에 올라가거나 벗어남 (@s = 플레이어): 올라가면 판이 붉게 밝아지고 커진다 + 짧은 틱 소리
execute as @e[type=minecraft:text_display,tag=rlk_dth_hl] run function rlk:player/death/hl_off
execute if score #ptOn tmp matches 1 as @e[type=minecraft:text_display,tag=rlk_dth_b2,limit=1] run function rlk:player/death/hl_on
execute if score #ptOn tmp matches 1 unless score #k16 snd matches 1 run function rlk:snd/f413
scoreboard players operation #dthHov tmp = #ptOn tmp
