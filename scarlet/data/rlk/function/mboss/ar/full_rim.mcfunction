# GENERATED dispatcher: rlk:mboss/ar/<aid>/full_rim of the fight arena (#mbAr mb = arena n; unset or 0 = the plaza).
$execute unless score #mbAr mb matches 1.. run return run function rlk:mboss/ar/plaza/full_rim {kp:$(kp)}
$execute if score #mbAr mb matches 5 run return run function rlk:mboss/ar/hr_field/full_rim {kp:$(kp)}
