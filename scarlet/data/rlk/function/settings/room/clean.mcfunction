# 흰 방을 접는다 (@s = 플레이어; settings/room/finish · vanilla · 둘째 플레이어). 여러 번 불러도 같다. 자리 · 화면 · dead 는 부른 쪽이 정한다
# 스킬 설명: 하던 것을 치우고 들어올 때 적어 둔 점수를 되돌린다
execute if entity @s[tag=rlk_shw] run function rlk:settings/room/sk/off
kill @e[tag=rlk_wd]
kill @e[tag=rlk_dth]
execute if score @s dthP matches 6.. run attribute @s minecraft:scale base reset
attribute @s minecraft:gravity modifier remove rlk:death
# 게임 모드 · 손의 구성 요소(핫바는 다음 틱에 새로 채워진다: player/hotbar/fill)
gamemode creative @s[tag=rlk_wd_gc]
gamemode survival @s[tag=rlk_wd_gs]
tag @s remove rlk_wd_gc
tag @s remove rlk_wd_gs
execute if score @s dthP matches 6.. run clear @s *[minecraft:custom_data~{rlk_ui:{}}]
# 아바타: 다시 몸
execute unless entity @s[tag=rlk_body] run tag @e[tag=rlk_av,limit=1] add rlk_body
execute as @e[tag=rlk_av,limit=1] run data merge entity @s {NoGravity:0b,Invulnerable:0b}
scoreboard players set @s dthP 0
scoreboard players set @s dthT 0
scoreboard players set #wdOn tmp 0
