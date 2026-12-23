# (a mob knocked down by a beta skill gets its AI back when it stands up: mob/kd/end)
execute unless entity @s[tag=rlk_bal_noai] unless score @s kdT matches 1.. run data merge entity @s {NoAI:0b}
tag @s remove rlk_bal_noai
