# 사망 연출을 접는다 (@s = 플레이어; finish · leave · vanilla · uninstall). 여러 번 불러도 같다. 제목 줄 · dead · 플레이어의 자리는 부른 쪽이 정한다
kill @e[tag=rlk_dth]
function rlk:player/death/pose_off
# 아바타: 다시 '몸'(F5 일 때만: 개발자 모드는 플레이어가 몸), 중력 · 피격 원래대로
execute unless entity @s[tag=rlk_body] run tag @e[tag=rlk_av,limit=1] add rlk_body
execute as @e[tag=rlk_av,limit=1] run data merge entity @s {NoGravity:0b,Invulnerable:0b}
attribute @s minecraft:movement_speed modifier remove rlk:death
attribute @s minecraft:jump_strength modifier remove rlk:death
attribute @s minecraft:knockback_resistance modifier remove rlk:death
scoreboard players set @s dthP 0
scoreboard players set @s dthT 0
scoreboard players set #dthOn tmp 0
scoreboard players set #dthHov tmp 0
