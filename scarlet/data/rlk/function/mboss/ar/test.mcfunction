# GENERATED dispatcher: rlk:mboss/ar/<aid>/test of the fight arena (#mbAr mb = arena n; unset or 0 = the plaza).
execute unless score #mbAr mb matches 1.. run return run function rlk:mboss/ar/plaza/test
execute if score #mbAr mb matches 5 run return run function rlk:mboss/ar/hr_field/test
