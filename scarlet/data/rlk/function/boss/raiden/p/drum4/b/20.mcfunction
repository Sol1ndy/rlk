# 패턴 14 북 4: 160 ~ 167틱
execute if score #pt rdm matches 165 if function rlk:boss/raiden/p/drum4/r/7 run return 0
execute if score #pt rdm matches ..164 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 165.. run function rlk:boss/raiden/p2/glide/hold
execute at @s if score #pt rdm matches 160 run function rlk:boss/raiden/p/drum4/k/160
execute at @s if score #pt rdm matches 161 run function rlk:boss/raiden/p/drum4/k/161
execute at @s if score #pt rdm matches 162 run function rlk:boss/raiden/p/drum4/k/162
execute at @s if score #pt rdm matches 163 run function rlk:boss/raiden/p/drum4/k/163
execute at @s if score #pt rdm matches 164 run function rlk:boss/raiden/p/drum4/k/164
execute if score #pt rdm matches 165 as @e[type=minecraft:text_display,tag=rlk_rd_t165] run data modify entity @s {} merge from entity @s data.a
