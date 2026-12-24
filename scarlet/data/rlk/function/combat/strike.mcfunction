# 기본 공격의 판정 (@s = 플레이어, at 몸; player/tick 이 atkHit 가 0 이 되는 틱에 한 번). 이번 타 = atkStep 0..3, 물리 피해(원소 · 레벨 보정 없음)
scoreboard players operation #coef tmp = #na1 tmp
execute if score @s atkStep matches 1 run scoreboard players operation #coef tmp = #na2 tmp
execute if score @s atkStep matches 2 run scoreboard players operation #coef tmp = #na3 tmp
execute if score @s atkStep matches 3 run scoreboard players operation #coef tmp = #na4 tmp
# 오버 드라이브(버스트 스킬 3): 근접 공격력
execute if score #od sk matches 1.. run scoreboard players operation #coef tmp *= #odD sk
execute if score #od sk matches 1.. run scoreboard players operation #coef tmp /= #100 tmp
scoreboard players set #basic tmp 1
# 몹의 경직 · 밀림(보스는 없음): 4타는 더 세게
scoreboard players operation #hitSt tmp = #stunBasic tmp
scoreboard players operation #hitKb tmp = #kbBasic tmp
execute if score @s atkStep matches 3 run scoreboard players operation #hitSt tmp = #stunFin tmp
execute if score @s atkStep matches 3 run scoreboard players operation #hitKb tmp = #kbFin tmp
# 치명타 판정(치명타 확률 · 피해는 고정 스탯: player/stats)
execute store result score #rng tmp run random value 1..100
scoreboard players set #crit tmp 0
execute if score #rng tmp <= @s critChance run scoreboard players set #crit tmp 1
# 데미지 = 공격력 × 계수% (치명타 시 × 치명타 피해%)
scoreboard players operation #dmg tmp = @s atk
scoreboard players operation #dmg tmp *= #coef tmp
scoreboard players operation #dmg tmp /= #100 tmp
execute if score #crit tmp matches 1 run scoreboard players operation #dmg tmp *= @s critDamage
execute if score #crit tmp matches 1 run scoreboard players operation #dmg tmp /= #100 tmp
scoreboard players set #elem tmp 0
scoreboard players set #stunHit tmp 1
scoreboard players set #hitLanded tmp 0
scoreboard players set #mobKilled tmp 0
scoreboard players set #killBoss tmp 0
# 범위(대상마다 기본 데미지에서 시작): 1 · 2 · 4타 = 3.5칸(4타 3.8칸) 안에서 몸이 바라보는 앞쪽 180도, 3타(한 바퀴) = 둘레 3.3칸
scoreboard players operation #dmgBase tmp = #dmg tmp
#   먼 적에게 다가가는 걸음(pmLg 3, 1.2칸)은 1 · 2 · 3타의 판정 틱에 아직 끝나지 않았다(남은 0.43 · 0.43 · 0.31칸): 그만큼 더 닿는다(걸음이 끝난 자리에서 닿는 적은 맞는다)
execute if score @s atkStep matches 2 unless score @s pmLg matches 3 as @e[tag=rlk_mob,distance=..3.3] at @s run function rlk:combat/apply_reset
execute if score @s atkStep matches 2 if score @s pmLg matches 3 as @e[tag=rlk_mob,distance=..3.61] at @s run function rlk:combat/apply_reset
execute unless score @s atkStep matches 2 run function rlk:combat/melee_begin
execute if score @s atkStep matches 0..1 unless score @s pmLg matches 3 as @e[tag=rlk_mob,distance=..3.5] at @s run function rlk:combat/melee_apply
execute if score @s atkStep matches 0..1 if score @s pmLg matches 3 as @e[tag=rlk_mob,distance=..3.93] at @s run function rlk:combat/melee_apply
execute if score @s atkStep matches 3 as @e[tag=rlk_mob,distance=..3.8] at @s run function rlk:combat/melee_apply
execute unless score @s atkStep matches 2 run kill @e[tag=rlk_melee_origin]
execute if score @s atkStep matches 3 rotated ~ 0 positioned ^ ^0.1 ^1.9 run function rlk:combat/slam
execute if score #hitLanded tmp matches 1 run function rlk:combat/landed
execute if score #mobKilled tmp matches 1.. run function rlk:combat/on_kill
scoreboard players set #basic tmp 0
