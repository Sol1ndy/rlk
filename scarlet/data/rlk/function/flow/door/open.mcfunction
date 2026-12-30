# 문이 걷힌다 (실행자 없음; flow/op/done_i): 소용돌이가 사라지고(장면 i 의 끝에서 이미 걷혔으면 그대로) 홍련의 경기장으로 가는 길이 열린다. 여기부터는 이야기가 없던 때와 같다(이야기 9)
scoreboard players set #flSy fl 9
function rlk:field/door/open
function rlk:flow/gate/set {n:5,v:0}
data modify storage rlk:flow cp set from storage rlk:field map.arena.respawn
execute as @a[tag=player,limit=1] run function rlk:flow/spawnpt with storage rlk:flow cp
