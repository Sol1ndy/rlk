# 연출 카메라에 잡히는 틱 (@s = 플레이어; mboss/cam/hold_in): 플레이 화면의 색과 싸움의 화면 효과만 이름으로 뺀다(그 틱에 연출이 건 제 효과는 남는다). 낮은 체력이면 카메라가
# 풀린 뒤 HUD 가 HP 를 다시 그리면서 다시 건다(view/post/clear 가 #hHp sk 를 비운다)
function rlk:view/post/grade_off
function rlk:view/post/parry_off
function rlk:view/post/pdodge_off
function rlk:view/post/hit_off
function rlk:view/post/low_off
function rlk:view/post/ult_off
function rlk:view/post/yellow_off
function rlk:view/post/cut_off
# 패턴이 바꾼 시야(view/post/fov)도
attribute @s minecraft:movement_speed modifier remove rlk:pat_fov
# 검은 덮개가 여섯 틱 넘게 남은 장면(등장의 첫 틱)이면 그 아래에서 싸움의 효과들을 한 번 돌려 둔다: 접속마다 한 번
execute if score #warm sk matches 1 run return 0
execute unless data storage rlk:hr fx.ov{g:"black"} run return 0
execute store result score #a tmp run time query gametime
scoreboard players operation #a tmp -= #ovH hrFx
execute if score #a tmp matches ..-6 run function rlk:view/post/warm
