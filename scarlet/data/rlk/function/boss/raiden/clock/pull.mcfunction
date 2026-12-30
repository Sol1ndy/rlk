# @s = 가운데의 표식, #t2 = 머무는 거리(1/1000칸). 거리의 규칙(core/sep)과 같은 셈이고 미는 쪽만 안이다
scoreboard players set #mbPlG mb -1
execute unless function rlk:mboss/mv/plpos run return 0
execute store result score #bx_px rdm run data get entity @s Pos[0] 1000
execute store result score #bx_pz rdm run data get entity @s Pos[2] 1000
scoreboard players operation #bx_qx rdm = #bx_px rdm
scoreboard players operation #bx_qx rdm -= #mbPX mb
scoreboard players operation #bx_qz rdm = #bx_pz rdm
scoreboard players operation #bx_qz rdm -= #mbPZ mb
execute unless score #bx_qx rdm matches -8000..8000 run return 0
execute unless score #bx_qz rdm matches -8000..8000 run return 0
scoreboard players operation #bx_n rdm = #bx_qx rdm
scoreboard players operation #bx_n rdm *= #bx_qx rdm
scoreboard players operation #bx_k rdm = #bx_qz rdm
scoreboard players operation #bx_k rdm *= #bx_qz rdm
scoreboard players operation #bx_n rdm += #bx_k rdm
scoreboard players set #bx_r rdm 0
function rlk:boss/raiden/core/sep/root
scoreboard players operation #bx_d rdm = #bx_r rdm
scoreboard players operation #bx_p rdm = #bx_d rdm
scoreboard players operation #bx_p rdm -= #t2 rdm
execute if score #bx_p rdm matches ..0 run return 0
execute if score #bx_p rdm matches 400.. run scoreboard players set #t2 rdm 0
execute if score #bx_p rdm matches 251.. run scoreboard players set #bx_p rdm 250
execute if score #t2 rdm matches 0 run scoreboard players set #bx_p rdm 330
scoreboard players operation #bx_k rdm = #bx_qx rdm
scoreboard players operation #bx_k rdm *= #c5 rdm
scoreboard players operation #bx_k rdm *= #c10 rdm
scoreboard players operation #bx_k rdm /= #bx_d rdm
execute store result storage rlk:rdm bx.x double 0.001 run scoreboard players get #bx_k rdm
scoreboard players operation #bx_k rdm = #bx_qz rdm
scoreboard players operation #bx_k rdm *= #c5 rdm
scoreboard players operation #bx_k rdm *= #c10 rdm
scoreboard players operation #bx_k rdm /= #bx_d rdm
execute store result storage rlk:rdm bx.z double 0.001 run scoreboard players get #bx_k rdm
function rlk:player/shift/on
execute if entity 524c4b50-4d52-4947-8000-000000000030 run function rlk:boss/raiden/clock/step with storage rlk:rdm bx
execute if entity 524c4b50-4d52-4947-8000-000000000030 run function rlk:player/shift/off
scoreboard players set #mbPlG mb -1
