# The cards of the blade's light summoned this tick (rlk_hr_tro) stand on her model now (tick: right after the teleport that puts them
# there): from here on they glide with it. Summoned with a glide they would swing in from the south (a new display's own turn).
execute as @e[type=minecraft:item_display,tag=rlk_hr_tro] run data modify entity @s teleport_duration set value 1
tag @e[type=minecraft:item_display,tag=rlk_hr_tro] remove rlk_hr_tro
scoreboard players set #sw_o hr 0
