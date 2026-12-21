# 기본공격 처리 (@s = 공격한 플레이어, at @s). scarlet/ 팩: 루미네의 2타 콤보, 물리 피해(원소 · 레벨 보정 없음)
# 이번 타(콤보 단계)의 계수: 1타 #na1 / 2타 #na2 (%, char/lumine/def)
scoreboard players operation #coef tmp = #na1 tmp
execute if score @s comboStep matches 1 run scoreboard players operation #coef tmp = #na2 tmp
# 다음 타까지 간격의 %(평균 100)
scoreboard players set #naD tmp 100
scoreboard players set #basic tmp 1
function rlk:combat/do_swing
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
# 물리 피해
scoreboard players set #elem tmp 0
scoreboard players set #stunHit tmp 1
scoreboard players set #hitLanded tmp 0
scoreboard players set #mobKilled tmp 0
scoreboard players set #killBoss tmp 0
scoreboard players set #killMini tmp 0
# 전방 범위 공격: 사거리 3.5칸 안에서 몸이 바라보는 앞쪽 180도만 타격 (대상마다 기본 데미지에서 시작)
scoreboard players operation #dmgBase tmp = #dmg tmp
function rlk:combat/melee_begin
execute as @e[tag=rlk_mob,distance=..3.5] at @s run function rlk:combat/melee_apply
kill @e[tag=rlk_melee_origin]
# 효과음: 스윙(항상) + 타격 시 둔탁 추가 + 치명타 핑 추가
execute unless score #k23 snd matches 1 run function rlk:snd/f23
execute unless score #k24 snd matches 1 run function rlk:snd/f24
execute if score #hitLanded tmp matches 1 unless score #k25 snd matches 1 run function rlk:snd/f25
execute if score #hitLanded tmp matches 1 unless score #k26 snd matches 1 run function rlk:snd/f26
execute if score #hitLanded tmp matches 1 if score #crit tmp matches 1 unless score #k27 snd matches 1 run function rlk:snd/f27
execute if score #hitLanded tmp matches 1 run function rlk:combat/on_hit
execute if score #mobKilled tmp matches 1.. run function rlk:combat/on_kill
scoreboard players set #basic tmp 0
