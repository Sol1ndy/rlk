# 다섯째 북이 터졌다(@s = 몸, drum/burst 의 마지막 줄): 2페이즈가 여기서 끝난다. 모든 것을 거두고, 바람과 음악이 멎고, 이야기의 장면 f 가 시작된다. 장면의 끝이 flow/op/done_f 로 3페이즈(p3/begin)를 부른다
scoreboard players set #mbFloorHit mb 0
function rlk:boss/raiden/core/pat/cut
kill @e[type=minecraft:marker,tag=rlk_mb_hz]
tag @s add rlk_mb_inv
tag @s remove rlk_bal_pend
# 퍼펙트 닷지의 느린 화면도 여기서 끝난다: 세계가 선 틱에는 이 모듈이 돌지 않아(mboss/main) 장면의 첫 틱을 놓칠 수 있다
function rlk:player/def/beat/end
# 체력바는 이 타격까지 그린 채로 장면의 첫 틱까지 남는다(장면이 도는 한 틱이 감춘다): 마지막 타격과 컷 사이에 화면에서 아무것도 먼저 사라지지 않는다
function rlk:mboss/bars
scoreboard players set #mbBarOff mb 1
# 붉은 끝(방금 잃은 체력)은 체력바가 멎은 동안에는 줄지 않는다: 여기서 잊지 않으면 장면이 끝난 뒤에 다시 보인다
scoreboard players reset @s buTrail
scoreboard players set #mbBalOff mb 1
scoreboard players set #ph rdm 5
scoreboard players set #sct rdm -1
scoreboard players set #opn rdm 0
scoreboard players set #rec rdm 0
scoreboard players set #stg rdm 0
scoreboard players set #nx rdm 0
scoreboard players set #kd rdm 0
scoreboard players set #kdm rdm 0
scoreboard players set #skc rdm 0
scoreboard players set #skd rdm 0
scoreboard players set #gv rdm 0
function rlk:boss/raiden/p2/still
function rlk:mboss/music/stop
function rlk:story/go {s:"f"}
