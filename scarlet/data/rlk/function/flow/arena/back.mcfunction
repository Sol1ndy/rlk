# 경기장 입구로 (@s = 플레이어; 홍련전에서 쓰러짐 · 전투가 취소됨 · 시작을 받지 않음 · 다시 도전(flow/retry)). 단계 5, 틈을 열고, 맵의 arena.respawn
# (틈 바로 밖, 경기장 쪽을 봄)에 세우고 체크포인트 · 부활 자리도 거기로, 체력 가득, 경기장 겉모습은 기본(달)으로(flow/arena/look_home).
# 다시 걸어 들어가면 홍련전이 처음(CS0)부터 다시 시작한다.
# 일심정토로 통하는 문이 아직 서 있으면(라이덴과의 싸움) 그 문 앞으로
execute if score #flSy fl matches ..8 run return run function rlk:flow/door/back
scoreboard players set #flSt fl 5
scoreboard players set #flW fl 0
function rlk:flow/gate/set {n:5,v:0}
data modify storage rlk:flow cp set from storage rlk:field map.arena.respawn
function rlk:flow/go with storage rlk:flow cp
function rlk:flow/spawnpt with storage rlk:flow cp
scoreboard players operation @s curHealth = @s maxHealth
function rlk:flow/arena/look_home
