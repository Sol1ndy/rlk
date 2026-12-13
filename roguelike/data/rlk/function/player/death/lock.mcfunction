# @s = 플레이어 (개발자 모드: 몸 = 플레이어 자신). 쓰러진 동안 움직이지도 밀리지도 않게(player/death/cleanup 이 푼다)
attribute @s minecraft:movement_speed modifier remove rlk:death
attribute @s minecraft:movement_speed modifier add rlk:death -1 add_multiplied_total
attribute @s minecraft:jump_strength modifier remove rlk:death
attribute @s minecraft:jump_strength modifier add rlk:death -1 add_multiplied_total
attribute @s minecraft:knockback_resistance modifier remove rlk:death
attribute @s minecraft:knockback_resistance modifier add rlk:death 1 add_value
