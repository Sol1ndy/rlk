# 패턴 34 던지고 따라가기: 27틱
execute at @e[type=minecraft:marker,tag=rlk_rd_lock,limit=1] run function rlk:mboss/mv/glide {t:4}
kill @e[type=minecraft:marker,tag=rlk_rd_lock,limit=1]
