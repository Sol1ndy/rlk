# GENERATED dispatcher: rlk:mboss/ar/<aid>/ok of the fight arena (#mbAr mb = arena n; 0 = no fight yet: nothing).
execute if score #mbAr mb matches 5 run return run function rlk:mboss/ar/hr_field/ok
execute if score #mbAr mb matches 6 run return run function rlk:mboss/ar/rd_plane/ok
return fail
