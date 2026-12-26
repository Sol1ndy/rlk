# 7칸 넘게 처졌다 (@s = 표식, at @s; flow/cp/choose · reach): 플레이어의 발자취를 따라 달린다. 열여덟 칸을 넘었거나 자꾸 막히면 보이지 않을 때 가까이 옮긴다
execute if score #cpD fl matches 3 if function rlk:flow/cp/far run return 0
execute if score #cpK fl matches 12.. if function rlk:flow/cp/far run return 0
# 2.2칸 안에 닿은 것 가운데 가장 새것까지는 지나왔다. 남은 것 가운데 가장 가까운 것으로, 없으면 플레이어에게 곧장
scoreboard players set #cpNo fl 0
execute as @e[type=minecraft:marker,tag=rlk_cp_bc,distance=..2.2] run scoreboard players operation #cpNo fl > @s flCt
execute if score #cpNo fl matches 1.. as @e[type=minecraft:marker,tag=rlk_cp_bc] if score @s flCt <= #cpNo fl run kill @s
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run tp @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_cp_bc,sort=nearest,limit=1] run tp @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] ~ ~ ~
function rlk:flow/cp/set/run
execute facing entity @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^-1 unless entity @s[distance=..1.3] run scoreboard players set #cpSt fl 5
