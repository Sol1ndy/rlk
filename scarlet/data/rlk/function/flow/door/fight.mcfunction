# 라이덴과의 싸움을 연다 (실행자 없음, 검은 화면 아래; flow/op/black/done. 플레이어는 이미 일심정토에 서 있다). 엔진이 받지 않으면 문 앞으로
scoreboard players set #flSt fl 6
scoreboard players set #flBs fl 1
scoreboard players set #flW fl 0
data remove storage rlk:flow pk
execute as @a[tag=player] run scoreboard players operation @s curHealth = @s maxHealth
# 입장의 소리와 어둠 없이(mboss/tp_quiet, 한 번)
scoreboard players set #tpQ mb 1
function rlk:mboss/sp/start {id:"raiden"}
execute unless score #spOk mb matches 1 as @a[tag=player,limit=1] run return run function rlk:flow/door/back
scoreboard players set #opP fl 4
function rlk:flow/door/fight_wait
