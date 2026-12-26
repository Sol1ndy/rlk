# 플레이어를 보고 선다(@s = 몸): 6.5칸 안이면 화면에서 그의 옆자리로 비켜서, 멀리 있으면 가리지 않으니 그 자리에서
execute at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ ~
function rlk:boss/raiden/core/dist
execute if score #d rdm matches 651.. run return 0
scoreboard players set #bs rdm 12
scoreboard players set #bkI rdm 0
function rlk:boss/raiden/core/blink/pick
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ ~
kill @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1]
