# 다 막았다(@s = 몸): 창을 놓지 못한 라이덴이 제 소용돌이로 끌려 나온다. 셋째 바퀴였으면 고리도 함께 닫힌다
kill @e[type=minecraft:item_display,tag=rlk_rd_lt]
execute if score #lap rdm matches 3.. run scoreboard players set #ckR rdm 0
execute if score #lap rdm matches 3.. run function rlk:boss/raiden/fx/p3/ring_shut
execute if score #lap rdm matches 3.. at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] positioned ~ ~1.2 ~ run function rlk:boss/raiden/fx/snd/p3/ring_shut
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] positioned ~ ~1.2 ~ run function rlk:boss/raiden/fx/snd/p3/lap
tag @s remove rlk_mb_inv
scoreboard players set #mbFloorHit mb 0
function rlk:boss/raiden/ally/ring/rest
function rlk:boss/raiden/p3/opn/rift
