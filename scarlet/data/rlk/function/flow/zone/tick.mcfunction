# 공터 #flSt(1 ~ 4) 매 틱 (@s = 살아 있는 플레이어, at @s). 기다리는 중(#flZs 0)이면 몸이 공터 원(zones[n].c, r) 안에 들어섰는지(→ flow/zone/start).
# 싸우는 중이면 0.5초마다 그 공터의 자리 표시 몹이 남았는지(flow/zone/check), 1초마다 멀리 밀려난 몹을 공터 가운데로(flow/zone/leash)
execute if score #flZs fl matches 0 run return run function rlk:flow/zone/wait with storage rlk:flow zc
execute if score #flSt fl matches 4 run function rlk:flow/zone/feed
execute if score #flTk fl matches 13 run function rlk:flow/zone/leash with storage rlk:flow zc
execute if score #flTk fl matches 0 run function rlk:flow/zone/check with storage rlk:flow zc
execute if score #flTk fl matches 10 run function rlk:flow/zone/check with storage rlk:flow zc
