# 검은 화면 아래의 한 틱 (실행자 없음; flow/tick, #opP fl 1 이상): #opP 1 덮는 중(#opI 틱) · 2 일심정토의 땅을 기다림 · 3 옮긴 뒤 40틱 · 4 싸움이 서기를 기다림. #opT 그 단계의 틱
# 플레이어가 없거나 쓰러져 있으면 기다린다(돌아오면 flow/op/black/again)
execute unless entity @a[tag=player,scores={dead=0},limit=1] run return 0
execute as @a[tag=player,limit=1] run function rlk:flow/op/black/hold
# 먼 자리의 청크가 아직 읽히지 않았다
execute if score #flGo fl matches 1 run return run function rlk:flow/go_tick
scoreboard players add #opT fl 1
execute if score #opP fl matches 1 if score #opT fl > #opI fl run return run function rlk:flow/op/black/load
execute if score #opP fl matches 2 if score #opT fl matches 10.. run return run function rlk:flow/op/black/wait
execute if score #opP fl matches 3 if score #opT fl matches 40.. run return run function rlk:flow/op/black/done
execute if score #opP fl matches 4 run function rlk:flow/door/fight_wait
