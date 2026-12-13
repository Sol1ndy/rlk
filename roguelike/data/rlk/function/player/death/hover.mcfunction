# 조준한 버튼이 바뀜 (@s = 플레이어): 조준한 버튼은 커지고 밝아진다(선택 공간과 같은 방식) + 짧은 틱 소리
execute as @e[type=minecraft:text_display,tag=rlk_dth_hl] run function rlk:player/death/hl_off
execute if score #dthRay tmp matches 1 as @e[type=minecraft:text_display,tag=rlk_dth_b1,limit=1] run function rlk:player/death/hl_on
execute if score #dthRay tmp matches 2 as @e[type=minecraft:text_display,tag=rlk_dth_b2,limit=1] run function rlk:player/death/hl_on
execute if score #dthRay tmp matches 1.. unless score #k16 snd matches 1 run function rlk:snd/f413
scoreboard players operation #dthHov tmp = #dthRay tmp
