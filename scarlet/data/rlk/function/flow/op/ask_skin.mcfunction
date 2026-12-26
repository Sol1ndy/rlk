# 흰 방으로 (@s = 플레이어, at @s; flow/op/ask): 갈 수 있는 첫 틱에(갈 수 없을 때 room/start 를 부르면 채팅에 설정이 뜬다: settings/may 를 먼저 본다)
execute if score #opT fl matches ..29 run return 0
function rlk:settings/may
execute if score #wdMay tmp matches 1 run function rlk:settings/room/start
