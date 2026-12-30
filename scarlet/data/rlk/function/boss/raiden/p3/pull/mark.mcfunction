# 끌려 나올 자리를 고른다(@s = 몸): 플레이어의 앞, 화면에서 그의 옆. 거기에 소용돌이가 열린다
scoreboard players set #bs rdm 15
execute if score #ph rdm matches 7 run scoreboard players set #bs rdm 17
scoreboard players set #bkI rdm 0
function rlk:boss/raiden/core/blink/pick
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] positioned ~ 203.4 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^-1.2 run function rlk:boss/raiden/fx/p3/vortex {t:8}
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] positioned ~ 203.4 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^-1.2 run function rlk:boss/raiden/fx/snd/p3/vortex_open
