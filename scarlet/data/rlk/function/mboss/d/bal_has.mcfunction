# GENERATED: return 1 when the running boss (#mbId mb) has the balance gauge (registry "bal", rlk:bal/init).
execute if score #mbId mb matches 21 run return 1
execute if score #mbId mb matches 22 run return 1
return fail
