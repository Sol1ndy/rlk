# 왼 손목의 보랏빛 번개 (@s = 표식, at @s; flow/cp/think, 여덟 틱에 한 번): 1 ~ 3초마다 한 번, 달리는 동안은 쉰다. 없어진 부품도 여기서 다시 세운다
scoreboard players set #cpP fl 0
execute unless entity 524c4b4d-4852-4400-8000-000000000000 run return run function rlk:flow/cp/mend
scoreboard players remove #cpV fl 1
execute if score #cpV fl matches 1.. run return 0
execute store result score #cpV fl run random value 2..5
execute if score #cpSt fl matches 2 run return 0
function rlk:boss/scarlet/rig/anchor/hand_l
tag @e[type=minecraft:marker,tag=rlk_hr_anchor] remove rlk_mb_aux
execute at @e[type=minecraft:marker,tag=rlk_hr_anchor,limit=1] run function rlk:story/fx/wrist
scoreboard players set #cpL fl 6
