# From mboss/world in a special fight (#mbMode 1), before the libraries and the module tick: out of bounds of the fight arena.
execute if score #mbAr mb matches 1.. if score #mbOn mb matches 1 unless entity @a[tag=player,scores={devMode=1}] as @e[tag=rlk_body,limit=1] at @s run function rlk:mboss/ar/oob
