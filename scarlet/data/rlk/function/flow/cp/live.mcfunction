# 그녀의 한 틱 (@s = 표식, at @s; flow/cp/tick): 몸(flow/cp/act), 그 뒤에 고개. 고개는 말하는 동안(#lsT fl: flow/ls/tick)과 다시 바로 할 때까지만 돌린다
function rlk:flow/cp/act
execute unless score #lsT fl matches 1.. if score #cpR fl matches 0 run return 0
execute at @s run function rlk:flow/cp/gaze
