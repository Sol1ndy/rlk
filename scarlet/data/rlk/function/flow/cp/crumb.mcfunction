# 플레이어의 발자취 하나 (at 몸의 바닥; flow/cp/look): 한 칸쯤마다, 스물네 개까지. 번호(flCt)가 클수록 새것
summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_pet","rlk_cp_bc","rlk_cp_bn"]}
scoreboard players add #cpN fl 1
scoreboard players operation @e[type=minecraft:marker,tag=rlk_cp_bn,limit=1] flCt = #cpN fl
tag @e[type=minecraft:marker,tag=rlk_cp_bn] remove rlk_cp_bn
scoreboard players operation #cpNo fl = #cpN fl
scoreboard players remove #cpNo fl 24
execute as @e[type=minecraft:marker,tag=rlk_cp_bc] if score @s flCt <= #cpNo fl run kill @s
