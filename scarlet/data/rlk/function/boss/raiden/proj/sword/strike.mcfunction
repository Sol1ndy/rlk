# 날아온 칼의 판정(@s = 몸, 닿기 한 틱 앞): 칼이 닿을 만큼 가까이 있는 아바타의 자리에, 없으면 칼이 갈 자리에
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzNoParry mb 0
execute as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s positioned ~ 201 ~ at @e[tag=rlk_body,limit=1,distance=..3.6] positioned ~ 201 ~ run function rlk:mboss/hz/disc {r:11,tell:1,dmg:40}
execute as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s positioned ~ 201 ~ unless entity @e[tag=rlk_body,limit=1,distance=..3.6] positioned ^ ^ ^2.4 run function rlk:mboss/hz/disc {r:11,tell:1,dmg:40}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/p3_throw
