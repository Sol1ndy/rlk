# 물러날 자리 (@s = 표식, at @s 에서 다가온 것을 보는 쪽; flow/cp/aside): 뒤로 2.5칸, 막혔으면 뒤쪽 양옆
execute positioned ^ ^ ^-2.5 if function rlk:flow/cp/free run return run tp @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] ~ ~ ~
execute positioned ^2 ^ ^-1.5 if function rlk:flow/cp/free run return run tp @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] ~ ~ ~
execute positioned ^-2 ^ ^-1.5 if function rlk:flow/cp/free run tp @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] ~ ~ ~
