# 날아가는 것의 한 틱(@s = 몸, 패턴의 틱 뒤): 앞서 친 것의 결과, 떠 있는 창, 한 걸음, 플레이어가 다음 걸음에 쓸리는가
execute if score #pr rdm matches 1.. run function rlk:boss/raiden/proj/wait
execute if score #ph rdm matches 1 if entity @e[type=minecraft:marker,tag=rlk_rd_pl,tag=!rlk_rd_pf,limit=1] run function rlk:boss/raiden/proj/lance/hang
execute if score #ph rdm matches 4 if entity @e[type=minecraft:marker,tag=rlk_rd_pl,tag=!rlk_rd_pf,limit=1] run function rlk:boss/raiden/proj/spear/hang
execute as @e[type=minecraft:marker,tag=rlk_rd_pl,tag=rlk_rd_pf] at @s run function rlk:boss/raiden/proj/lance/go
execute as @e[type=minecraft:marker,tag=rlk_rd_pg] at @s run function rlk:boss/raiden/proj/line/go
execute if score #pat rdm matches 21 as @e[type=minecraft:marker,tag=rlk_rd_po] at @s run function rlk:boss/raiden/proj/ring/go
execute at @e[tag=rlk_body,limit=1] positioned ~ 202.25 ~ as @e[type=minecraft:marker,tag=rlk_rd_pl,tag=rlk_rd_pf,tag=!rlk_rd_pd,distance=..2.55] at @s run function rlk:boss/raiden/proj/near
execute at @e[tag=rlk_body,limit=1] positioned ~ 202.25 ~ as @e[type=minecraft:marker,tag=rlk_rd_pg,tag=rlk_rd_pf,tag=!rlk_rd_pd,distance=..2.05] at @s run function rlk:boss/raiden/proj/near
execute if score #dgEnd cb > #now cb at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] positioned ~ 202.25 ~ as @e[type=minecraft:marker,tag=rlk_rd_pl,tag=rlk_rd_pf,tag=!rlk_rd_pd,distance=..2.55] at @s run function rlk:boss/raiden/proj/near_dg
execute if score #dgEnd cb > #now cb at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] positioned ~ 202.25 ~ as @e[type=minecraft:marker,tag=rlk_rd_pg,tag=rlk_rd_pf,tag=!rlk_rd_pd,distance=..2.05] at @s run function rlk:boss/raiden/proj/near_dg
execute store result score #pj rdm if entity @e[type=minecraft:marker,tag=rlk_rd_pj]
execute if score #pj rdm matches 0 if score #pr rdm matches 1.. run scoreboard players set #pj rdm 1
