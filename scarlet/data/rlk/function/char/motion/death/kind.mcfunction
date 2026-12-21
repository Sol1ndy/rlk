# @s = player: which rig plays the death motion for the character (and its weapon) of this moment.
scoreboard players set @s dmKind 0
execute if score #charN tmp matches 1 run scoreboard players set @s dmKind 9
scoreboard players operation @s dmChar = #charN tmp
