# 날아갈 길을 잰다(@s = 몸): 아바타와 몸을 잇는 선을 따라 아바타 반대쪽으로 6칸, 반 칸씩 재어 설 수 없는 자리의 앞에서 끝난다
execute store result score #kdx0 rdm run data get entity @s Pos[0] 1000
execute store result score #kdz0 rdm run data get entity @s Pos[2] 1000
scoreboard players operation #kdx1 rdm = #kdx0 rdm
scoreboard players operation #kdz1 rdm = #kdz0 rdm
kill @e[type=minecraft:marker,tag=rlk_rd_pr]
execute at @e[tag=rlk_body,limit=1] facing entity @s feet rotated ~ 0 positioned as @s positioned ~ 201 ~ run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_pr","rlk_room","rlk_mb_aux"]}
execute at @e[tag=rlk_body,limit=1] facing entity @s feet rotated ~ 0 positioned as @s run tp @e[type=minecraft:marker,tag=rlk_rd_pr,limit=1] ~ 201 ~ ~ 0
scoreboard players set #kds rdm 0
execute as @e[type=minecraft:marker,tag=rlk_rd_pr,limit=1] at @s run function rlk:boss/raiden/core/kd/probe
execute if entity @e[type=minecraft:marker,tag=rlk_rd_pr,limit=1] store result score #kdx1 rdm run data get entity @e[type=minecraft:marker,tag=rlk_rd_pr,limit=1] Pos[0] 1000
execute if entity @e[type=minecraft:marker,tag=rlk_rd_pr,limit=1] store result score #kdz1 rdm run data get entity @e[type=minecraft:marker,tag=rlk_rd_pr,limit=1] Pos[2] 1000
kill @e[type=minecraft:marker,tag=rlk_rd_pr]
scoreboard players set #kdm rdm 1
execute unless score @s rdRigC matches 58.. run function rlk:boss/raiden/rig/play/kd_fly
execute if score @s rdRigC matches 58.. run function rlk:boss/raiden/rig3/play/p3_kd_fly
