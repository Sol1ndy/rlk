# NoAI for the groggy, remembering whether the mob had it before (a mob on the floor from a beta skill: mob/kd/start knows)
execute if data entity @s {NoAI:1b} unless score @s kdT matches 1.. run tag @s add rlk_bal_noai
execute if score @s kdT matches 1.. if entity @s[tag=rlk_kd_noai] run tag @s add rlk_bal_noai
data merge entity @s {NoAI:1b}
