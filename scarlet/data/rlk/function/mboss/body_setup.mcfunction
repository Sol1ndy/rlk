function rlk:mboss/body_tag with storage rlk:mboss cur
# fixed HP (no levels): max = current = cur.hp; mob/setup keeps a body whose mhpM is already set
execute store result score @s mhp0 run data get storage rlk:mboss cur.hp
execute unless score @s mhp0 matches 1.. run scoreboard players set @s mhp0 1
scoreboard players operation @s mhpM = @s mhp0
scoreboard players operation @s mhpC = @s mhp0
function rlk:mob/vhp_pin
attribute @s minecraft:follow_range base set 128
attribute @s minecraft:attack_damage base set 0
attribute @s minecraft:movement_speed base set 0
function rlk:mob/setup
attribute @s minecraft:knockback_resistance base set 1
attribute @s minecraft:explosion_knockback_resistance base set 1
execute store result storage rlk:mboss a.s double 0.01 run data get storage rlk:mboss cur.scale 100
function rlk:mboss/body_scale with storage rlk:mboss a
scoreboard players set @s mres 0
