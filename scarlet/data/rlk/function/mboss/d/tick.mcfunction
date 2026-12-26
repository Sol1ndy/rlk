# GENERATED dispatcher: rlk:<fn root>/tick of the running boss (#mbId mb = registry n).
# balance gauge (registry "bal", mboss_lib.BAL_HOOKS): a groggy body (@s grgT >= 1) runs its bal_tick instead (last line: no extra command otherwise)
execute if score #mbId mb matches 21 unless score @s grgT matches 1.. run return run function rlk:boss/scarlet/tick
execute if score #mbId mb matches 22 unless score @s grgT matches 1.. run return run function rlk:boss/raiden/tick
execute if score @s grgT matches 1.. run return run function rlk:mboss/d/bal_tick
