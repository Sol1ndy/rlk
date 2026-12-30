# 자리 pulled_ck: 아바타에서 2.4칸, 화면의 -48도 가운데 #bkI 번째부터. 1 = 찾았다
execute if score #bkI rdm matches 0 run scoreboard players set #bkA rdm -48
function rlk:boss/raiden/core/blink/base
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] positioned ^ ^ ^2.4 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute unless score #bkI rdm matches 0 at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~-48 0 positioned ^ ^ ^2.4 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/24 run return 1
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/30 run return 1
return fail
