# 보스의 직접 타격이 플레이어에게 들어옴 (@s = 플레이어; mboss/hurt · mboss/hurt_bol 이 부름). 입력: #cmDmg tmp = 원피해(보스 공격력 ×
# 계수 × dmgMul × atkMul 이 이미 곱해짐), #cmKB tmp = 넉백 세기(0 = 없음, 출처 = rlk_plkb_source), 피해 문맥은 mboss/hurt_ctx 가 정했다.
# 받는 피해 = 원피해 × #defK / (#defK + 방어력) 은 player/take_damage. roguelike/ 의 cm/hit_pl2 를 원소 없이 옮긴 것
scoreboard players set #parT tmp 0
scoreboard players operation #dmgIn tmp = #cmDmg tmp
execute at @e[tag=rlk_body,limit=1] positioned ~ ~1.62 ~ run function rlk:player/take_damage
execute if score #dodged tmp matches 1 run return 0
execute if score #parT tmp matches 1.. run return 0
execute if score #cmKB tmp matches 1.. if entity @e[tag=rlk_plkb_source,limit=1] run function rlk:player/knockback/start
execute as @e[tag=rlk_body,limit=1] at @s run function rlk:player/hit_fx
