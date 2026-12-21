# NoAI for the groggy, remembering whether the mob had it before
execute if data entity @s {NoAI:1b} run tag @s add rlk_bal_noai
data merge entity @s {NoAI:1b}
