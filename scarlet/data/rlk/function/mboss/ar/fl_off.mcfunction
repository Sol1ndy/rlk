# GENERATED dispatcher: rlk:mboss/ar/<aid>/fl_off of the fight arena (#mbAr mb = arena n; 0 = no fight yet: nothing).
execute if score #mbAr mb matches 5 run return run function rlk:mboss/ar/hr_field/fl_off
execute if score #mbAr mb matches 6 run return run function rlk:mboss/ar/rd_plane/fl_off
