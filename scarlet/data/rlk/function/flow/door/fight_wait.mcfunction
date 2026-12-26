# 싸움이 서기를 기다린다 (실행자 없음, 검은 화면 아래; flow/door/fight · flow/op/black/tick): 선 바로 그 틱에 장면 e. 시작이 취소되었으면 문 앞으로
execute if score #mbOn mb matches 1 run return run function rlk:flow/door/e
execute if score #spWait mb matches 1 run return 0
execute as @a[tag=player,limit=1] run function rlk:flow/door/back
