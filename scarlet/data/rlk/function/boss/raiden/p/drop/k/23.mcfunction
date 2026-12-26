# 패턴 6 머리 위에서 내려꽂기: 23틱
execute at @e[type=minecraft:marker,tag=rlk_rd_lock,limit=1] run function rlk:mboss/mv/glide {t:4}
kill @e[type=minecraft:marker,tag=rlk_rd_lock,limit=1]
function rlk:boss/raiden/rig/volt/high
