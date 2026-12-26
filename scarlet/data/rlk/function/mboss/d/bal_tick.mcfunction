# GENERATED dispatcher: rlk:<fn root>/bal_tick of the running boss with the balance gauge (registry "bal").
execute if score #mbId mb matches 21 run return run function rlk:boss/scarlet/bal_tick
execute if score #mbId mb matches 22 run return run function rlk:boss/raiden/bal_tick
return fail
