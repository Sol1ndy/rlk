# 끊긴 장면을 다시 (실행자 없음; flow/on_join · flow/on_death · flow/op/tick, 이야기 2 · 3 · 5 · 8): 검은 화면을 지나 그 장면을 처음부터
execute if score #stOn st matches 1 run function rlk:story/stop
execute if score #flSy fl matches 2 run return run function rlk:flow/op/black/on {k:1,in:0}
execute if score #flSy fl matches 3 run return run function rlk:flow/op/black/on {k:2,in:0}
execute if score #flSy fl matches 8 run return run function rlk:flow/op/black/on {k:4,in:0}
function rlk:flow/op/black/on {k:5,in:0}
