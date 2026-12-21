# @s = enemy with a gauge, in combat/apply_mods (before the boss incoming hooks / HP floors; never true damage): a groggy
# enemy takes the tier %. (No hit takes balance here: the only source is the perfect parry, bal/hit.)
execute if score @s grgT matches 1.. run function rlk:bal/amp
