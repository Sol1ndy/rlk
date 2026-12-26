# @s = 몸, 아바타가 거의 한가운데에 있다: 나가는 길은 그녀가 보는 쪽이다
kill @e[type=minecraft:marker,tag=rlk_rd_bx]
execute at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_bx","rlk_room","rlk_mb_aux"]}
execute store result score #bx_ux rdm run data get entity @e[type=minecraft:marker,tag=rlk_rd_bx,limit=1] Pos[0] 1000
execute store result score #bx_uz rdm run data get entity @e[type=minecraft:marker,tag=rlk_rd_bx,limit=1] Pos[2] 1000
kill @e[type=minecraft:marker,tag=rlk_rd_bx,limit=1]
scoreboard players operation #bx_ux rdm -= #bx_px rdm
scoreboard players operation #bx_uz rdm -= #bx_pz rdm
function rlk:boss/raiden/core/sep/push
