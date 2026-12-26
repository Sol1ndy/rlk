# 번개 고리가 떠난다(@s = 몸): 언월도의 자루가 찍은 자리에서. 같은 틱의 proj/tick 이 첫 걸음을 잰다
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^1.2 positioned ~ 201 ~ run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_pj","rlk_rd_po","rlk_rd_pn","rlk_room","rlk_mb_aux"]}
scoreboard players set @e[type=minecraft:marker,tag=rlk_rd_pn] rdm -1
tag @e[type=minecraft:marker,tag=rlk_rd_pn] remove rlk_rd_pn
scoreboard players add #pj rdm 1
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^1.2 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p2/ring
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^1.2 run function rlk:boss/raiden/fx/snd/p2/ring
