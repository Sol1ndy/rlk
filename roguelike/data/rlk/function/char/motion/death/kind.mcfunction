# @s = player: which rig plays the death motion for the character (and its weapon) of this moment.
scoreboard players set @s dmKind 0
execute if score #charN tmp matches 5 unless score @s arM matches 1.. run scoreboard players set @s dmKind 1
execute if score #charN tmp matches 5 if score @s arM matches 1.. run scoreboard players set @s dmKind 2
execute if score #charN tmp matches 3 unless score @s skM matches 1.. run scoreboard players set @s dmKind 3
execute if score #charN tmp matches 3 if score @s skM matches 1.. run scoreboard players set @s dmKind 4
execute if score #charN tmp matches 6 run scoreboard players set @s dmKind 5
execute if score #charN tmp matches 1 run scoreboard players set @s dmKind 9
execute if score #charN tmp matches 4 run scoreboard players set @s dmKind 9
execute if score #charN tmp matches 7 run scoreboard players set @s dmKind 9
execute if score #charN tmp matches 8 run scoreboard players set @s dmKind 9
scoreboard players operation @s dmChar = #charN tmp
