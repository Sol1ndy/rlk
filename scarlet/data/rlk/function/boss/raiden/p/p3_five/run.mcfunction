# 물을 가르며 오는 검기의 한 틱(@s = 그 표식, at 그 자리와 방향): 플레이어의 옆줄까지 남은 길을 남은 틱(#fly)으로 나눠 곧게 간다
function rlk:mboss/mv/local
scoreboard players operation #t rdm = #mbLf mb
scoreboard players operation #t rdm /= #fly rdm
execute if score #t rdm matches ..599 run scoreboard players set #t rdm 600
execute if score #t rdm matches 2401.. run scoreboard players set #t rdm 2400
execute store result storage rlk:rdm fly.d double 0.001 run scoreboard players get #t rdm
function rlk:boss/raiden/p3/fly with storage rlk:rdm fly
scoreboard players remove #fly rdm 1
