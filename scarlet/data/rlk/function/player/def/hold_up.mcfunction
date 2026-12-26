# 막기가 서 있는 틱 (@s = 플레이어; player/def/hold): 몸은 조준선을 본다(view/aim; 뗀 뒤 칼을 내리는 다섯 틱까지). 칼을 든 채로 잇는 자세는 클립 31(guard_hold)
# 퍼펙트 패링의 동작(11)은 풀리는 틱까지 그대로 둔다: 몸은 조준선이 아니라 공격한 적을 본다(char/motion/beat/parry)
execute if score @s pmClip matches 11 if score #gdT view < @s pmOut run return 0
execute if score @s vAimT matches ..5 run scoreboard players set @s vAimT 6
execute if score @s pmClip matches 31 run return 0
# 개발자 모드(아바타 없음)
execute if entity @s[tag=rlk_body] run return 0
# 누른 F 의 자세(5)는 칼이 멈춰 있는 9틱까지 두고 같은 자세에서 잇는다. 막고 밀린 칼(6)은 밀렸다가 돌아오기 시작할 때, 움찔(7)은 그 동작이 풀리는 틱에.
# 그 밖의 동작과 걸음에서는 바로
execute if score @s pmClip matches 5 if score #gdT view matches ..9 run return 0
execute if score @s pmClip matches 6 if score #gdT view matches ..4 run return 0
execute if score @s pmClip matches 7 if score #gdT view < @s pmOut run return 0
scoreboard players operation #gdC view = @s pmClip
# 누른 순간에 고른 적(view/lock)을 놓고 조준선을 따라간다
tag @e[tag=rlk_lock] remove rlk_lock
function rlk:char/motion/go/guard_hold
# 다른 자세에서는 세 틱에 든다(go 가 이 틱의 첫 자세를 쓴 뒤에 정한다: char/motion/after)
execute unless score #gdC view matches 5 run scoreboard players set @s pmBlend 3
