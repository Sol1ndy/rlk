# 화면이 다 검다 (실행자 없음; flow/op/black/tick): 장면이 세워 둔 몸들을 걷고, 골짜기로 가는 길이면 바로 옮기고(먼 청크는 flow/go 가 기다린다), 일심정토면 그 땅부터
function rlk:flow/op/black/veil
function rlk:flow/cp/off
function rlk:story/cast_off
execute if score #opK fl matches 2 run return run function rlk:flow/op/black/move
execute if score #opK fl matches 4..5 run return run function rlk:flow/op/black/move
scoreboard players set #opP fl 2
function rlk:flow/op/black/wait
