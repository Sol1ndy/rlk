# 1단계: 쓰러지는 중 (@s = 플레이어; 매 틱). 제목 줄은 연출의 것(vBig 을 세워 둔다: view/tick 이 틱마다 1 줄임)
scoreboard players set @s vBig 3
execute if entity @e[tag=rlk_av,limit=1] if data storage rlk:death pin.x run function rlk:player/death/pin with storage rlk:death pin
# 화면이 어두워진다: #dthF0 틱부터 #dthFN 틱 동안(클라이언트가 프레임마다 섞는다), #dthBk 틱에 다 검은 화면을 다시 보냄
execute if score @s dthT = #dthF0 tmp run function rlk:player/death/fade_dark
execute if score @s dthT = #dthBk tmp run function rlk:player/death/fade_hold
# 검은 화면 아래에서 사망 공간으로
execute if score @s dthT >= #dthRoom tmp run return run function rlk:player/death/enter
scoreboard players add @s dthT 1
