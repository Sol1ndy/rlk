# 2단계 · 1단계 패링 (#parT tmp 2 / 1; player/take_damage 가 부름): #dmgIn × 남기는 % / 100, 최소 1
execute if score #parT tmp matches 2 run scoreboard players operation #dmgIn tmp *= #parKeep2 tmp
execute if score #parT tmp matches 1 run scoreboard players operation #dmgIn tmp *= #parKeep1 tmp
scoreboard players operation #dmgIn tmp /= #100 tmp
execute if score #dmgIn tmp matches ..0 run scoreboard players set #dmgIn tmp 1
