# 바닥의 번개가 떠난다(@s = 몸): -20 · 0 · 20도. 한 부채는 한 번만 맞는다(한 묶음). 같은 틱의 첫 걸음에 1.6칸 앞에 온다
function rlk:mboss/grp_new
scoreboard players operation #pg1 rdm = #mbGrp mb
execute at @s rotated as @s rotated ~-20 0 positioned ^ ^ ^0.5 positioned ~ 201 ~ run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_pj","rlk_rd_pg","rlk_rd_pg1","rlk_rd_pf","rlk_rd_pn","rlk_room","rlk_mb_aux"]}
execute at @s rotated as @s rotated ~0 0 positioned ^ ^ ^0.5 positioned ~ 201 ~ run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_pj","rlk_rd_pg","rlk_rd_pg1","rlk_rd_pf","rlk_rd_pn","rlk_room","rlk_mb_aux"]}
execute at @s rotated as @s rotated ~20 0 positioned ^ ^ ^0.5 positioned ~ 201 ~ run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_pj","rlk_rd_pg","rlk_rd_pg1","rlk_rd_pf","rlk_rd_pn","rlk_room","rlk_mb_aux"]}
execute as @e[type=minecraft:marker,tag=rlk_rd_pn] at @s facing entity @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] feet rotated ~180 0 run tp @s ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:marker,tag=rlk_rd_pn] rdm 16
tag @e[type=minecraft:marker,tag=rlk_rd_pn] remove rlk_rd_pn
scoreboard players add #pj rdm 3
