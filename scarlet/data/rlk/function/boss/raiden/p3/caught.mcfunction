# 펴진 손바닥이 칼을 붙잡았다(@s = 몸): 그 타는 들어가지 않고(p3/incoming), 이 틱에 되받는다
scoreboard players set #cgt rdm 0
function rlk:boss/raiden/core/pat/off
kill @e[type=minecraft:marker,tag=rlk_rd_p]
scoreboard players set #fs rdm 0
scoreboard players set #nx rdm 38
function rlk:boss/raiden/ai3/start
execute as @a[tag=player,scores={dead=0},limit=1] run function rlk:boss/raiden/p3/held
