# 자리 edge: 아바타에서 14칸, 지금 있는 쪽을 화면의 ±14도 안으로 당긴 각도. #bkI: 0 이면 적어도 11도 비켜서고, 1 이면 화면의 오른쪽으로 그만큼, 2 이면 카메라의 줄에. 1 = 찾았다
execute if score #bkA rdm matches 15.. run scoreboard players set #bkA rdm 14
execute if score #bkA rdm matches ..-15 run scoreboard players set #bkA rdm -14
execute if score #bkI rdm matches 0 run function rlk:boss/raiden/core/blink/aside/11
execute if score #bkI rdm matches 1 if score #bkA rdm matches ..10 run scoreboard players set #bkA rdm 11
execute if score #bkI rdm matches 2 run scoreboard players set #bkA rdm 0
function rlk:boss/raiden/core/blink/base
# 그만큼 물러날 자리가 없으면 그쪽에서 설 수 있는 가장 먼 곳, 9칸도 없으면 화면의 14도 · -14도에서, 그다음은 화면 안의 다른 쪽, 끝내 없으면 반대편
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] positioned ^ ^ ^14 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] positioned ^ ^ ^13 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] positioned ^ ^ ^12 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] positioned ^ ^ ^11 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] positioned ^ ^ ^10 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] positioned ^ ^ ^9 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~14 0 positioned ^ ^ ^14 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~14 0 positioned ^ ^ ^13 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~14 0 positioned ^ ^ ^12 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~14 0 positioned ^ ^ ^11 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~14 0 positioned ^ ^ ^10 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~14 0 positioned ^ ^ ^9 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~-14 0 positioned ^ ^ ^14 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~-14 0 positioned ^ ^ ^13 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~-14 0 positioned ^ ^ ^12 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~-14 0 positioned ^ ^ ^11 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~-14 0 positioned ^ ^ ^10 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated as @a[tag=player,limit=1] rotated ~-14 0 positioned ^ ^ ^9 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/140 run return 1
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/115 run return 1
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] if function rlk:boss/raiden/core/blink/ring/90 run return 1
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated ~180 ~ positioned ^ ^ ^14 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated ~180 ~ positioned ^ ^ ^13 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated ~180 ~ positioned ^ ^ ^12 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated ~180 ~ positioned ^ ^ ^11 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated ~180 ~ positioned ^ ^ ^10 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] rotated ~180 ~ positioned ^ ^ ^9 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
return fail
