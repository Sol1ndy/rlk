# 흰 방에 있는 동안(dthP 5 ~ 7)의 체력 (@s = 플레이어; player/health_tick 이 매 틱). 보이는 체력은 그대로 두고 들어온 바닐라 피해는 버린다
execute if score @s hpDth matches 1.. run return run function rlk:settings/room/vanilla
execute if score @s hpDmg matches 1.. run effect give @s minecraft:instant_health 1 20 true
scoreboard players set @s hpDmg 0
scoreboard players set @s hpOk 0
