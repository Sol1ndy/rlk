# 이 표식이 함께 걷는 홍련이다 (@s = 표식, at @s; flow/cp/take · on)
tag @s add rlk_cp
tag @s add rlk_hr_part
tag @s remove rlk_st_hr
scoreboard players operation @s flGn = #cpG fl
summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_pet","rlk_cp_to"]}
scoreboard players set #cpB fl 0
scoreboard players set #cpP fl 0
scoreboard players set #cpS fl 2
scoreboard players set #cpD fl 0
scoreboard players set #cpW fl 0
scoreboard players set #cpV fl 6
scoreboard players set #cpL fl 0
scoreboard players set #cpU fl 0
scoreboard players set #cpR fl 0
function rlk:flow/cp/set/stand
