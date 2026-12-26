# 라이덴과의 싸움(이 판에서는 2페이즈까지)이 끝났다 (실행자 없음; boss/raiden/core/over, 화면은 이미 검다): 싸움을 접고, 검은 화면 아래에서 문 앞으로(flow/op/black → flow/door/out).
# 홍련은 이제 없다
function rlk:mboss/cleanup
scoreboard players set #opF fl 0
scoreboard players set #flBs fl 0
scoreboard players set #flSt fl 5
scoreboard players set #flSy fl 8
scoreboard players set #flW fl 0
execute as @a[tag=player] run scoreboard players operation @s curHealth = @s maxHealth
execute as @a[tag=player,limit=1] run function rlk:flow/door/cp
function rlk:flow/op/black/on {k:4,in:0}
