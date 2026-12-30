# 장면 j 가 끝났다(@s = 몸, flow/op/done_j · seal/alone): 홍련과 검기를 이어받고 이 틱에 그 한 번이 시작된다
execute unless score #ph rdm matches 8 run return 0
scoreboard players set #ph rdm 6
scoreboard players set #sld rdm 1
scoreboard players set #due rdm 0
scoreboard players set #sq rdm 10
scoreboard players set #fs rdm 0
scoreboard players set #ow rdm 0
scoreboard players set #last rdm 0
scoreboard players set #lf rdm 0
scoreboard players set #rdy rdm 0
scoreboard players set #opn rdm 0
scoreboard players set #rec rdm 0
scoreboard players set #stg rdm 0
scoreboard players set #kd rdm 0
scoreboard players set #kdm rdm 0
scoreboard players set #kdRe rdm 0
scoreboard players set #skc rdm 0
scoreboard players set #skd rdm 0
scoreboard players set #own rdm 0
function rlk:boss/raiden/p3/floor
scoreboard players operation @s mhpC > #mbFloor mb
scoreboard players set #mbFloorHit mb 0
tag @s remove rlk_mb_inv
tag @s remove rlk_bal_hid
tag @s remove rlk_bal_pend
tag @s add rlk_bodyr
# 균형은 새로 찬다: 이 한 번이 깎는 세 칸에 그로기가 겹치지 않는다
scoreboard players set @s balMax 20
scoreboard players set @s bal 20
scoreboard players set @s balT 0
scoreboard players set @s balF 0
scoreboard players set #mbBalOff mb 0
function rlk:bal/ui/draw
scoreboard players set #mbBarOff mb 0
execute if score #mbMusPh mb matches 0 run function rlk:mboss/music/set {ph:1}
scoreboard players set #dc rdm -2
scoreboard players set #mv rdm -1
execute unless entity @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/raiden/ally/take
scoreboard players set #nx rdm 44
function rlk:boss/raiden/ai3/start
# 틱의 밖이다: 방금 튼 클립의 0틱을 바로 보인다
execute at @s run function rlk:boss/raiden/rig3/tick
execute as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] at @s run function rlk:boss/raiden/ally/live
