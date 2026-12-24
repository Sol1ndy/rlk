# E2 shoved back to f 7.2 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^7.2 if function rlk:boss/scarlet/seq/lib/ok run return run function rlk:mboss/mv/leap {t:10,h:5}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^6.4 if function rlk:boss/scarlet/seq/lib/ok run return run function rlk:mboss/mv/leap {t:10,h:5}
