# 일심정토로 통하는 문 앞 (단계 5, 이야기 4 ~ 6; @s = 살아 있는 플레이어, at @s; flow/tick). 소용돌이가 서 있는 동안 그 뒤의 길(홍련의 경기장 틈 = 관문 5)은 닫혀 있다
# 엔진의 시험 시작(boss/test/special)으로 이미 전투가 돌고 있으면 흐름도 싸움의 단계로 받는다(flow/arena/tick 과 같다)
execute if score #spOn mb matches 1 run return run scoreboard players set #flSt fl 6
execute if score #flSy fl matches 6 run return run function rlk:flow/door/wait
# 몸이 문 앞의 길목에 들어섰다: 장면 d
execute in minecraft:overworld if entity @e[tag=rlk_body,x=880,y=199,z=104,dx=21,dy=8,dz=14,limit=1] run function rlk:flow/door/talk
