# 갈 쪽으로 돈다 (@s = 표식, at @s; flow/cp/act, #cpSt 5): 제자리에서 디디면서 한 틱에 18도까지. 45도 안에 들면 나아간다. 거의 등 뒤면(144도) 한쪽으로 돌기부터
execute unless score #cpC fl matches 1 run function rlk:flow/cp/set/pace
function rlk:boss/scarlet/rig/c/op_walk/run
execute unless score @s hrRigT matches 1..5 unless score @s hrRigT matches 7..11 unless score @s hrRigT matches 13.. run function rlk:flow/cp/foot
execute facing entity @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^-1 unless entity @s[distance=..1.9] positioned as @s rotated ~20 0 run return run tp @e[tag=rlk_hr_part] ~ ~ ~ ~ 0
execute facing entity @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^3 facing entity @s feet facing ^ ^ ^-1 positioned as @s run tp @e[tag=rlk_hr_part] ~ ~ ~ ~ 0
execute facing entity @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^-1 unless entity @s[distance=..0.77] run return 0
scoreboard players set #cpSt fl 1
execute unless score #flZs fl matches 1 run function rlk:flow/cp/up
