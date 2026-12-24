# 평타를 휘두르는 동안(swHold)의 이동 키 (@s = 플레이어; view/move). 사용자 12-24: 「공격 중에는 이동이 안 되게 해. 다만 방향을 입력하면 다음 공격이 그 방향으로 나가도록 해」
# 걷지도 돌지도 않는다: 몸은 타가 나간 쪽을 본 채 서 있고, 앞으로 나가는 걸음은 평타의 것뿐이다(combat/lunge_tick). 누르고 있는 키는 닷지의 방향(#inAct · #inx · #inz view)과
# 다음 타의 방향(combat/face)이 되고, 휘두르기가 끝나는 틱부터 그쪽으로 걷는다
execute if score #f view matches 0 if score #s view matches 0 run return run function rlk:view/idle
# 클릭과 함께 누른 이동 키: 클라이언트는 한 틱의 클릭을 먼저, 이동 키를 그 뒤에 보내고, 손가락도 똑같이 내려가지 않는다. 타가 시작된 뒤의 두 틱(pmTick 0 · 1, 판정은 그 뒤다) 안에
# 새로 누른 키가 있으면 나갈 쪽을 다시 정한다. 떼기만 한 것은 그대로 둔다
execute unless score #vDk view matches 1 if score @s pmClip matches 1..4 if score @s pmTick matches 0..1 unless score #f view matches 0 unless score #f view = @s atkBF run function rlk:combat/face_late
execute unless score #vDk view matches 1 if score @s pmClip matches 1..4 if score @s pmTick matches 0..1 unless score #s view matches 0 unless score #s view = @s atkBS run function rlk:combat/face_late
function rlk:view/dir
function rlk:view/unit
function rlk:view/idle
