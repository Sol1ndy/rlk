# 사라지는 박자로(@s = 몸): 이제부터 라이덴은 맞지 않고 끊기지 않으며 균형도 없다
scoreboard players set #ph rdm 7
tag @s add rlk_mb_inv
tag @s remove rlk_bal_hid
tag @s remove rlk_bal_pend
scoreboard players set @s balMax 0
scoreboard players set @s bal 0
scoreboard players set @s balT 0
scoreboard players set @s balF 0
data remove storage rlk:bal brow
scoreboard players set #mbBalOff mb 1
scoreboard players set #hnd rdm 0
scoreboard players set #hng rdm 0
scoreboard players set #rok rdm 0
scoreboard players set #due rdm 0
scoreboard players set #rdy rdm 0
scoreboard players set #nx rdm 0
scoreboard players set #rec rdm 0
scoreboard players set #stg rdm 0
scoreboard players set #opn rdm 0
scoreboard players set #kd rdm 0
scoreboard players set #kdm rdm 0
scoreboard players set #skc rdm 0
scoreboard players set #skd rdm 0
scoreboard players set #tu rdm 0
scoreboard players set #hitn rdm 0
scoreboard players set #fs rdm 0
function rlk:boss/raiden/fade/level
