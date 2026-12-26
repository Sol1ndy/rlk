# 보여 주기의 시계 (@s = 플레이어, at @s; player/sk/input 이 태그 rlk_shw 인 매 틱 자기 대신 부른다: 입력의 차례에 스킬을 시작해야 클립과 시계가 진짜와 같은 틱에 간다)
scoreboard players set #sig sk 0
scoreboard players set #rcG sk 0
scoreboard players add #wkT tmp 1
execute if score #wkS tmp matches 1 run return run function rlk:settings/room/sk/run
execute if score #wkS tmp matches 2 run return run function rlk:settings/room/sk/buff
function rlk:settings/room/sk/rest
