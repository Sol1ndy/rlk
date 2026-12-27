# 자리 star: 아바타에서 7.5칸, 화면의 -42 · 42 · -21 · 21도 가운데 #bkI 번째부터. 1 = 찾았다
execute if score #bkI rdm matches 0 run scoreboard players set #bkA rdm -42
execute if score #bkI rdm matches 1 run scoreboard players set #bkA rdm 42
execute if score #bkI rdm matches 2 run scoreboard players set #bkA rdm -21
execute if score #bkI rdm matches 3 run scoreboard players set #bkA rdm 21
function rlk:boss/raiden/core/blink/base
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] positioned ^ ^ ^7.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute unless score #bkI rdm matches 0 at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~-42 0 positioned ^ ^ ^7.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute unless score #bkI rdm matches 1 at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~42 0 positioned ^ ^ ^7.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute unless score #bkI rdm matches 2 at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~-21 0 positioned ^ ^ ^7.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute unless score #bkI rdm matches 3 at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~21 0 positioned ^ ^ ^7.5 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/75 run return 1
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/65 run return 1
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/50 run return 1
return fail
