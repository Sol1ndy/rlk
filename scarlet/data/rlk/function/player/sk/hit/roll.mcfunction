# 스킬 타격 하나의 피해 (@s = 플레이어, 자리와 방향 = 치는 곳). 입력 #co sk = 계수(%). 치명타는 타격마다 한 번 정한다(평타와 같음)
function rlk:combat/clear_atkflags
scoreboard players set #basic tmp 0
scoreboard players set #skillDmg tmp 1
scoreboard players set #stunHit tmp 1
scoreboard players set #mobKilled tmp 0
scoreboard players set #killBoss tmp 0
scoreboard players set #killMini tmp 0
scoreboard players set #skHit sk 0
execute store result score #rng tmp run random value 1..100
scoreboard players set #crit tmp 0
execute if score #rng tmp <= @s critChance run scoreboard players set #crit tmp 1
# 오버 드라이브: 근접 스킬의 피해가 오른다(날아가는 검기 #far 1 은 아니다)
execute if score #od sk matches 1.. unless score #far sk matches 1 run scoreboard players operation #co sk *= #odD sk
execute if score #od sk matches 1.. unless score #far sk matches 1 run scoreboard players operation #co sk /= #100 tmp
scoreboard players operation #dmgBase tmp = @s atk
scoreboard players operation #dmgBase tmp *= #co sk
scoreboard players operation #dmgBase tmp /= #100 tmp
execute if score #crit tmp matches 1 run scoreboard players operation #dmgBase tmp *= @s critDamage
execute if score #crit tmp matches 1 run scoreboard players operation #dmgBase tmp /= #100 tmp
