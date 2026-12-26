# 자리 side: 아바타에서 2.7칸, 화면의 80 · -80도 가운데 지금 있는 쪽의 반대편부터. 1 = 찾았다
scoreboard players set #bkI rdm 0
execute if score #bkA rdm matches 0.. run scoreboard players set #bkI rdm 1
execute if score #bkI rdm matches 0 run scoreboard players set #bkA rdm 80
execute if score #bkI rdm matches 1 run scoreboard players set #bkA rdm -80
function rlk:boss/raiden/core/blink/base
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] positioned ^ ^ ^2.7 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute unless score #bkI rdm matches 0 at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~80 0 positioned ^ ^ ^2.7 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute unless score #bkI rdm matches 1 at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~-80 0 positioned ^ ^ ^2.7 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/27 run return 1
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/33 run return 1
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/42 run return 1
return fail
