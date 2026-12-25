# 스킨 설정을 눌렀다 (@s = 플레이어, at @s; settings/click): 화면이 하얘지고(10틱) 그 아래에서 흰 방으로 간다(settings/room/enter).
# 단계는 사망 연출의 점수를 같이 쓴다: dthP 5 들어가는 중 · 6 방 · 7 나가는 중, dthT 그 단계의 틱. dthP 1 이상을 보고 쉬는 곳(입력 · HUD · 청크 고정 …)이 여기서도 쉰다
execute if score @s dthP matches 1.. run return 0
function rlk:settings/may
execute unless score #wdMay tmp matches 1 run return run function rlk:settings/open
scoreboard players set @s dthP 5
scoreboard players set @s dthT 0
scoreboard players set #wdOn tmp 1
# 하던 것을 끝낸다(player/death/start 와 같다)
function rlk:player/dodge/cut
function rlk:view/stop_h
# 하얘지는 동안 맞지 않게(settings/room/clean 이 되돌린다)
execute as @e[tag=rlk_av,limit=1] run data merge entity @s {Invulnerable:1b}
title @s clear
function rlk:settings/room/white {in:10,stay:40,out:0}
scoreboard players set @s vBig 3
execute unless score #k347 snd matches 1 run function rlk:snd/f412
