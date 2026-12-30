# 장면 없이 세운다(@s = 라이덴의 몸): 사라진 채로 서고, 자리가 비면 꽃잎에서 내려선다
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ facing entity @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] feet rotated ~ 0 positioned ^-2.2 ^ ^-1 run function rlk:boss/raiden/ally/make
scoreboard players set #alSt rdm 5
scoreboard players set #alC rdm 10
execute as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/raiden/ally/hide
