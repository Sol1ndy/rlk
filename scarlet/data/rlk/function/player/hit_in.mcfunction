# 보스의 직접 타격이 플레이어에게 들어옴 (@s = 플레이어; mboss/hurt · mboss/hurt_bol 이 부름). 입력: #cmDmg tmp = 원피해(보스 공격력 ×
# 계수 × dmgMul × atkMul 이 이미 곱해짐), #cmKB tmp = 넉백 세기(0 = 없음, 출처 = rlk_plkb_source), 피해 문맥은 mboss/hurt_ctx 가 정했다.
# 받는 피해 = 원피해 × #defK / (#defK + 방어력) 은 player/take_damage. roguelike/ 의 cm/hit_pl2 를 원소 없이 옮긴 것
scoreboard players set #parT tmp 0
scoreboard players operation #dmgIn tmp = #cmDmg tmp
execute at @e[tag=rlk_body,limit=1] positioned ~ ~1.62 ~ run function rlk:player/take_damage
execute if score #dodged tmp matches 1 run return run scoreboard players set #hitStr sk 0
execute if score #parT tmp matches 1.. run return run scoreboard players set #hitStr sk 0
# 세기 #hitStr sk(부른 쪽이 정함): 0 보통 · 1 강함(넘어뜨린다) · 2 강력함(슈퍼아머도 깬다). 여기서 쓰고 0 으로 되돌린다
execute if score #kd sk matches 1.. run return run function rlk:player/kd/hit
execute if score #sa sk matches 1 if score #hitStr sk matches ..1 run return run function rlk:player/sk/armour
execute if score #hitStr sk matches 1.. if score @s curHealth matches 1.. run return run function rlk:player/kd/struck
scoreboard players set #hitStr sk 0
execute if score #cmKB tmp matches 1.. if entity @e[tag=rlk_plkb_source,limit=1] run function rlk:player/knockback/start
execute as @e[tag=rlk_body,limit=1] at @s run function rlk:player/hit_fx
