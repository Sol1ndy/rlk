# 4째 번개 창이 머리 위에 생긴다(@s = 몸)
execute at @s rotated as @s rotated ~ 0 positioned ^-2.1 ^5.3 ^0.4 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_pj","rlk_rd_pl","rlk_rd_pl3","rlk_room","rlk_mb_aux"]}
execute as @e[type=minecraft:marker,tag=rlk_rd_pl3,tag=!rlk_rd_pf,limit=1] at @s positioned ~ ~-1.25 ~ facing entity @e[tag=rlk_body,limit=1] feet positioned as @s run tp @s ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_pl3,tag=!rlk_rd_pf,limit=1] run function rlk:boss/raiden/fx/p2/spear {i:3}
execute at @e[type=minecraft:marker,tag=rlk_rd_pl3,tag=!rlk_rd_pf,limit=1] run function rlk:boss/raiden/fx/snd/lance_form
scoreboard players add #pj rdm 1
