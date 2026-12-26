# 오프닝 한 틱 (실행자 없음; flow/tick, 이야기 1 ~ 3 이고 검은 화면이 아닌 때)
execute if score #flSy fl matches 1 as @a[tag=player,limit=1] at @s run return run function rlk:flow/op/ask
execute if score #flSy fl matches 1 run return 0
# 장면 a 의 끝은 엔진이 스스로 b 로 잇는다: b 의 시계가 돌기 시작하면(a 에 섰던 것들을 거둔 뒤다) 그때부터 이야기 3, 일심정토의 땅은 놓아준다
execute if score #flSy fl matches 2 if score #stT st matches 2.. if data storage rlk:story sc{s:"b"} run function rlk:flow/op/b
# 장면이 돌고 있지 않다(누가 멈췄다: 둘째 플레이어 · 개발자 모드): 살아 있는 플레이어가 있으면 다시 처음부터
execute unless score #stOn st matches 1 if entity @a[tag=player,scores={dead=0},limit=1] run function rlk:flow/op/resume
