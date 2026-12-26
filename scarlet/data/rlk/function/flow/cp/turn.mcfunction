# 플레이어 쪽으로 돌아선다 (@s = 표식, at @s; flow/cp/act): 디디면서 온몸으로, 한 틱에 14도까지. 15도 안에 들면 선다. 거의 등 뒤면(144도) 한쪽으로 돌기부터
function rlk:boss/scarlet/rig/c/op_walk/run
execute unless score @s hrRigT matches 1..5 unless score @s hrRigT matches 7..11 unless score @s hrRigT matches 13.. run function rlk:flow/cp/foot
execute facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^-1 if entity @s[distance=..0.26] run return run function rlk:flow/cp/set/stand
execute facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^-1 unless entity @s[distance=..1.9] positioned as @s rotated ~14 0 run return run tp @e[tag=rlk_hr_part] ~ ~ ~ ~ 0
execute facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^4 facing entity @s feet facing ^ ^ ^-1 positioned as @s run tp @e[tag=rlk_hr_part] ~ ~ ~ ~ 0
