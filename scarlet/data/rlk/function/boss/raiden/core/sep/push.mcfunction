# @s = 몸. #bx_d = 거리(1/1000칸), #bx_ux #bx_uz = 그녀에게서 아바타 쪽(천분율)
scoreboard players set #bx_p rdm 1410
scoreboard players operation #bx_p rdm -= #bx_d rdm
execute if score #bx_p rdm matches 251.. run scoreboard players set #bx_p rdm 250
scoreboard players operation #bx_k rdm = #bx_ux rdm
scoreboard players operation #bx_k rdm *= #c5 rdm
scoreboard players operation #bx_k rdm /= #c100 rdm
execute store result storage rlk:rdm bx.x double 0.001 run scoreboard players get #bx_k rdm
scoreboard players operation #bx_k rdm = #bx_uz rdm
scoreboard players operation #bx_k rdm *= #c5 rdm
scoreboard players operation #bx_k rdm /= #c100 rdm
execute store result storage rlk:rdm bx.z double 0.001 run scoreboard players get #bx_k rdm
execute if score #bx_p rdm matches 1.. run function rlk:player/shift/on
execute if entity 524c4b50-4d52-4947-8000-000000000030 run function rlk:boss/raiden/core/sep/step with storage rlk:rdm bx
execute if entity 524c4b50-4d52-4947-8000-000000000030 run function rlk:player/shift/off
execute if entity @e[tag=rlk_av,limit=1] run function rlk:boss/raiden/core/sep/motion
scoreboard players set #mbPlG mb -1
