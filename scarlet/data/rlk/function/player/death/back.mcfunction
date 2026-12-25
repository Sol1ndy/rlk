# 「돌아가기」 (@s = 플레이어, 사망 공간): 화면이 검어지고(#dthOut 틱) 그 아래에서 예전의 '죽은 뒤'가 일어난다(player/death/finish, #dthFinT 틱 뒤)
scoreboard players set @s dthP 3
# 누른 틱 = 0: 다음 틱부터 센다
scoreboard players set @s dthT 1
execute as @e[type=minecraft:text_display,tag=rlk_dth_hl] run function rlk:player/death/hl_off
scoreboard players set #dthHov tmp 0
scoreboard players set #ptOn tmp 0
function rlk:player/ptr/show
execute unless score #k347 snd matches 1 run function rlk:snd/f412
function rlk:player/death/fade_out
scoreboard players set @s vBig 3
