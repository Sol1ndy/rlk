# 플레이어를 방의 받침에 붙든다 (@s = 플레이어; settings/room/enter · p2 · p3 의 매 틱): 사망 공간의 그 받침(player/death/seat). 스킬 설명에서는 받침의 자리가 틱마다 다르다(settings/room/sk/seat)
execute if score #wdM tmp matches 2 run return run function rlk:settings/room/sk/seat
function rlk:player/death/seat
