# 패턴 14 북 4: 72 ~ 79틱
execute if score #pt rdm matches 75 if function rlk:boss/raiden/p/drum4/r/2 run return 0
execute if score #pt rdm matches 75..76 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..74 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 75..76 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 77.. run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 73..78 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run tp @e[type=minecraft:item_display,tag=rlk_rd_th] ~ ~ ~
execute at @s if score #pt rdm matches 72 run function rlk:boss/raiden/p/drum4/k/72
execute at @s if score #pt rdm matches 73 run function rlk:boss/raiden/p/drum4/k/73
execute at @s if score #pt rdm matches 74 run function rlk:boss/raiden/p/drum4/k/74
execute if score #pt rdm matches 75 as @e[type=minecraft:text_display,tag=rlk_rd_t75] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 77 run function rlk:boss/raiden/rig2/volt/v_g/low
execute at @s if score #pt rdm matches 78 run function rlk:boss/raiden/p/drum4/k/78
execute at @s if score #pt rdm matches 79 run function rlk:boss/raiden/p/drum4/k/79
