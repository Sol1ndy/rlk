# 순간이동을 그 자리에서 끝낸다(@s = 몸): 보이고, 맞고, 허물은 치운다. 돌고 있지 않아도 된다. 맞지 않는 꼬리표는 싸우는 동안(1 · 2 · 3페이즈)에만 거둔다: 등장과 쓰러짐의 것은 틀의 것이고, 마지막 시계에서는 clock.py 가 정한다
execute if score #gone rdm matches 1 if score #ph rdm matches ..2 run function rlk:boss/raiden/rig/unhide
execute if score #gone rdm matches 1 if score #ph rdm matches 4 run function rlk:boss/raiden/rig2/unhide
execute if score #gone rdm matches 1 if score #ph rdm matches 6..9 run function rlk:boss/raiden/rig3/unhide
tag @s remove rlk_bal_hid
scoreboard players set #gone rdm 0
scoreboard players set #bk rdm 0
scoreboard players set #bkL rdm 0
scoreboard players set #bkS rdm 0
scoreboard players set #inv rdm 0
scoreboard players set #free rdm 0
tag @s add rlk_bodyr
execute if score #ph rdm matches 1 run tag @s remove rlk_mb_inv
execute if score #ph rdm matches 4 run tag @s remove rlk_mb_inv
execute if score #ph rdm matches 6 run tag @s remove rlk_mb_inv
kill @e[type=minecraft:marker,tag=rlk_rd_bk]
function rlk:boss/raiden/ghost/clear
execute if score #ph rdm matches 4 run function rlk:boss/raiden/ghost2/clear
execute if score #ph rdm matches 6..9 run function rlk:boss/raiden/ghost3/clear
