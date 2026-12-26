# @s = 몸. 아바타의 이동에서, 이 틱이 끝날 때 규칙보다 더 가까워질 몫만 뺀다 (칸/틱 x 10000)
execute store result score #bx_mx rdm run data get entity @e[tag=rlk_av,limit=1] Motion[0] 10000
execute store result score #bx_mz rdm run data get entity @e[tag=rlk_av,limit=1] Motion[2] 10000
scoreboard players operation #bx_in rdm = #bx_mx rdm
scoreboard players operation #bx_in rdm *= #bx_ux rdm
scoreboard players operation #bx_k rdm = #bx_mz rdm
scoreboard players operation #bx_k rdm *= #bx_uz rdm
scoreboard players operation #bx_in rdm += #bx_k rdm
scoreboard players operation #bx_in rdm /= #cn1000 rdm
scoreboard players operation #bx_al rdm = #bx_d rdm
scoreboard players remove #bx_al rdm 1410
scoreboard players operation #bx_al rdm *= #c10 rdm
execute if score #bx_al rdm matches ..-1 run scoreboard players set #bx_al rdm 0
execute if score #bx_in rdm <= #bx_al rdm run return 0
scoreboard players operation #bx_in rdm -= #bx_al rdm
scoreboard players operation #bx_k rdm = #bx_ux rdm
scoreboard players operation #bx_k rdm *= #bx_in rdm
scoreboard players operation #bx_k rdm /= #c1000 rdm
scoreboard players operation #bx_mx rdm += #bx_k rdm
scoreboard players operation #bx_k rdm = #bx_uz rdm
scoreboard players operation #bx_k rdm *= #bx_in rdm
scoreboard players operation #bx_k rdm /= #c1000 rdm
scoreboard players operation #bx_mz rdm += #bx_k rdm
execute store result entity @e[tag=rlk_av,limit=1] Motion[0] double 0.0001 run scoreboard players get #bx_mx rdm
execute store result entity @e[tag=rlk_av,limit=1] Motion[2] double 0.0001 run scoreboard players get #bx_mz rdm
