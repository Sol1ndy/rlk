# player/dodge/way 의 개발자 모드(아바타 없이 플레이어가 몸): 예전대로 공격한 적에게서(없으면 몸이 보는 쪽의) 똑바로 뒤로
scoreboard players set #dgVr cb 0
execute store result score #cx tmp run data get entity @e[tag=rlk_body,limit=1] Pos[0] 100
execute store result score #cz tmp run data get entity @e[tag=rlk_body,limit=1] Pos[2] 100
kill @e[tag=rlk_dashmk]
execute if entity @e[tag=rlk_hc_atk,limit=1] at @e[tag=rlk_body,limit=1] facing entity @e[tag=rlk_hc_atk,limit=1] feet rotated ~180 0 positioned ^ ^ ^1 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_dashmk"]}
execute unless entity @e[tag=rlk_hc_atk,limit=1] at @e[tag=rlk_body,limit=1] rotated as @e[tag=rlk_body,limit=1] rotated ~180 0 positioned ^ ^ ^1 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_dashmk"]}
execute store result score #vx tmp run data get entity @e[tag=rlk_dashmk,limit=1] Pos[0] 100
execute store result score #vz tmp run data get entity @e[tag=rlk_dashmk,limit=1] Pos[2] 100
kill @e[tag=rlk_dashmk]
scoreboard players operation #vx tmp -= #cx tmp
scoreboard players operation #vz tmp -= #cz tmp
function rlk:player/dash_norm
scoreboard players operation @s dashDX = #ux tmp
scoreboard players operation @s dashDX *= #st10 tmp
scoreboard players operation @s dashDZ = #uz tmp
scoreboard players operation @s dashDZ *= #st10 tmp
scoreboard players operation @s dashUX = #ux tmp
scoreboard players operation @s dashUZ = #uz tmp
# (동작이 읽는 자리: 아바타가 없으면 돌릴 것도 없다)
execute store result storage rlk:pm face.dx double -0.01 run scoreboard players get @s dashUX
execute store result storage rlk:pm face.dz double -0.01 run scoreboard players get @s dashUZ
