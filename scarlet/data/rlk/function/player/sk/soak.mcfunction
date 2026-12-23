# 슈퍼아머 동안 받는 피해를 줄인다 (player/take_damage): #dmgIn × #saDmg / 100, 적어도 1
scoreboard players operation #dmgIn tmp *= #saDmg sk
scoreboard players operation #dmgIn tmp /= #100 tmp
execute if score #dmgIn tmp matches ..0 run scoreboard players set #dmgIn tmp 1
