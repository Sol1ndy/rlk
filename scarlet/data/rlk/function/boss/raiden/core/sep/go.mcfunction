# @s = 몸, 아바타가 가까이 있다. 1.4칸보다 가까우면 아바타를 똑바로 밀어낸다(1/1000칸으로 셈한다)
execute unless entity @a[tag=player,scores={dead=0},limit=1] run return 0
execute if entity @a[tag=rlk_mb_camh] run return 0
scoreboard players set #mbPlG mb -1
execute unless function rlk:mboss/mv/plpos run return 0
execute store result score #bx_px rdm run data get entity @s Pos[0] 1000
execute store result score #bx_pz rdm run data get entity @s Pos[2] 1000
scoreboard players operation #bx_qx rdm = #mbPX mb
scoreboard players operation #bx_qx rdm -= #bx_px rdm
scoreboard players operation #bx_qz rdm = #mbPZ mb
scoreboard players operation #bx_qz rdm -= #bx_pz rdm
execute unless score #bx_qx rdm matches -2500..2500 run return 0
execute unless score #bx_qz rdm matches -2500..2500 run return 0
scoreboard players operation #bx_n rdm = #bx_qx rdm
scoreboard players operation #bx_n rdm *= #bx_qx rdm
scoreboard players operation #bx_k rdm = #bx_qz rdm
scoreboard players operation #bx_k rdm *= #bx_qz rdm
scoreboard players operation #bx_n rdm += #bx_k rdm
execute if score #bx_n rdm matches 3062500.. run return 0
scoreboard players set #bx_r rdm 0
execute if score #bx_n rdm matches 400.. run function rlk:boss/raiden/core/sep/root
scoreboard players operation #bx_d rdm = #bx_r rdm
# 한가운데에 겹쳤으면 그녀가 보는 쪽으로 민다
execute if score #bx_d rdm matches ..9 run return run function rlk:boss/raiden/core/sep/face
scoreboard players operation #bx_ux rdm = #bx_qx rdm
scoreboard players operation #bx_ux rdm *= #c1000 rdm
scoreboard players operation #bx_ux rdm /= #bx_d rdm
scoreboard players operation #bx_uz rdm = #bx_qz rdm
scoreboard players operation #bx_uz rdm *= #c1000 rdm
scoreboard players operation #bx_uz rdm /= #bx_d rdm
function rlk:boss/raiden/core/sep/push
