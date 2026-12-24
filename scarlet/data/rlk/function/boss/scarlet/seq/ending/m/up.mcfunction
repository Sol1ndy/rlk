# E1 back out of reach to f 4.1 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^4.1 if function rlk:boss/scarlet/seq/lib/ok run return run function rlk:mboss/mv/leap {t:8,h:4}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^4.6 if function rlk:boss/scarlet/seq/lib/ok run return run function rlk:mboss/mv/leap {t:8,h:4}
