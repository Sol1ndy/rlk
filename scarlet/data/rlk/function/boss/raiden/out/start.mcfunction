# 다섯째 북이 터졌다(@s = 몸, drum/burst 의 마지막 줄): 모든 것이 멎고 갑주가 벗겨지기 시작한다. 이 틱의 리그가 클립의 0틱을 보인다
# 퍼펙트 닷지의 느린 화면 안에서 터졌으면 그것부터 끝낸다: 세계가 선 틱에는 이 모듈이 돌지 않는다
function rlk:player/def/beat/end
scoreboard players set #ph rdm 5
scoreboard players set #at rdm 0
scoreboard players set #opn rdm 0
scoreboard players set #rec rdm 0
scoreboard players set #stg rdm 0
scoreboard players set #nx rdm 0
scoreboard players set #gv rdm 0
scoreboard players set #skc rdm 0
scoreboard players set #skd rdm 0
function rlk:boss/raiden/p2/still
function rlk:mboss/music/stop
tag @s add rlk_mb_inv
kill @e[type=minecraft:marker,tag=rlk_mb_hz]
function rlk:boss/raiden/rig2/play/p2_out
