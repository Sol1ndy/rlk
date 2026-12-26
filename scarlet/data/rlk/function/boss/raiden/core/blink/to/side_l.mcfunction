# 자리 side_l: 아바타에서 4.4칸, 화면의 -56 · -48 · -64도 가운데 #bkI 번째부터. 1 = 찾았다
execute if score #bkI rdm matches 0 run scoreboard players set #bkA rdm -56
execute if score #bkI rdm matches 1 run scoreboard players set #bkA rdm -48
execute if score #bkI rdm matches 2 run scoreboard players set #bkA rdm -64
function rlk:boss/raiden/core/blink/base
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] positioned ^ ^ ^4.4 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute unless score #bkI rdm matches 0 at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~-56 0 positioned ^ ^ ^4.4 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute unless score #bkI rdm matches 1 at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~-48 0 positioned ^ ^ ^4.4 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute unless score #bkI rdm matches 2 at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~-64 0 positioned ^ ^ ^4.4 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/44 run return 1
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/38 run return 1
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/50 run return 1
return fail
