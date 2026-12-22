# @s = 플레이어 (player/death/enter): F5 시점의 받침에서 내려 받침을 지운다. 크기는 1/16 그대로 두고(개발자 모드도 같게) 중력을 없앤다: 사망 공간의
# 받침(player/death/seat)에서 웅크려 내려져도 화면이 움직이지 않는다. 개발자 모드의 이동 잠금은 푼다(시야각이 좁아진다; 이 방에서는 받침이 붙든다)
ride @s dismount
kill @e[tag=rlk_vseat]
attribute @s minecraft:scale base set 0.0625
attribute @s minecraft:gravity modifier remove rlk:death
attribute @s minecraft:gravity modifier add rlk:death -1 add_multiplied_total
attribute @s minecraft:movement_speed modifier remove rlk:death
attribute @s minecraft:jump_strength modifier remove rlk:death
