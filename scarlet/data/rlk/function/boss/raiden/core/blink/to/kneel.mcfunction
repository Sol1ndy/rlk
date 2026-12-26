# 자리 kneel: 아바타에서 3.6칸, 화면의 -28 · 36 · -44도 가운데 #bkI 번째부터. 1 = 찾았다
execute if score #bkI rdm matches 0 run scoreboard players set #bkA rdm -28
execute if score #bkI rdm matches 1 run scoreboard players set #bkA rdm 36
execute if score #bkI rdm matches 2 run scoreboard players set #bkA rdm -44
function rlk:boss/raiden/core/blink/base
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] positioned ^ ^ ^3.6 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute unless score #bkI rdm matches 0 at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~-28 0 positioned ^ ^ ^3.6 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute unless score #bkI rdm matches 1 at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~36 0 positioned ^ ^ ^3.6 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute unless score #bkI rdm matches 2 at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~-44 0 positioned ^ ^ ^3.6 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/36 run return 1
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/42 run return 1
return fail
