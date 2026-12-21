attribute @s minecraft:attack_damage base set 0
attribute @s minecraft:movement_speed base set 0
function rlk:mob/setup
attribute @s minecraft:knockback_resistance base set 1
attribute @s minecraft:explosion_knockback_resistance base set 1
execute if score #auxHpPct mb matches 1.. run function rlk:mboss/aux/pool_pct
scoreboard players operation @s mhpM = #auxHp mb
execute unless score @s mhpM matches 1.. run scoreboard players set @s mhpM 1
scoreboard players operation @s mhpC = @s mhpM
scoreboard players operation @s mres = #auxRes mb
# AP-FW (cm.md 13.12): the click shield size and the HP-bar height of this aux (one-shot options of aux/spawn)
execute if score #auxShW mb matches 1.. run function rlk:mboss/aux/shield_pre
execute if score #auxHbY mb matches -100..100 run function rlk:mboss/aux/hb_y
