# @s = 플레이어 (player/death/start): 로노바가 불사의 저주로 쓰러져 있는 동안 진짜 사망 — 되살아나는 길(char/ronova/die_end)을 타지 않고 상태만 접는다
scoreboard players set @s rnDie 0
attribute @s minecraft:movement_speed modifier remove rlk:ronova_die
attribute @s minecraft:jump_strength modifier remove rlk:ronova_die
effect clear @s minecraft:darkness
execute as @e[tag=rlk_av,limit=1] run data modify entity @s pose set value "standing"
