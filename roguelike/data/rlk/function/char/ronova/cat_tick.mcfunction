# 법구가 아바타 오른쪽 앞 위에 떠 있다 (@s = 플레이어): 1인칭이거나 아바타가 없으면 치운다. 1틱에 3도씩 돌고, 2초 주기로 위아래 0.1칸 떠다닌다
# round Z (레인 ZC): 자리(아바타 오른쪽 앞 위 + 2초 주기의 위아래)는 운반체 rlk_rncat_r 하나를 옮겨서, 도는 것은 10틱마다 cat_turn 으로.
# 그려지는 자리 · 빠르기는 예전과 같다(조각 25개를 매 틱 tp 하던 것: 틱당 tp 25번 · 패킷 25개 → tp 1번)
execute if entity @s[tag=rlk_body] run return run function rlk:char/ronova/cat_rm
execute unless entity @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run return run function rlk:char/ronova/cat_rm
execute unless entity @e[type=minecraft:block_display,tag=rlk_rncat_c,limit=1] run return run function rlk:char/ronova/cat_spawn
execute store result score #t1 tmp run time query gametime
scoreboard players operation #t2 tmp = #t1 tmp
scoreboard players operation #t2 tmp %= #c40 tmp
scoreboard players remove #t2 tmp 20
execute if score #t2 tmp matches ..-1 run scoreboard players operation #t2 tmp *= #neg1 tmp
scoreboard players add #t2 tmp 260
execute store result storage rlk:rn cat.dy double 0.005 run scoreboard players get #t2 tmp
function rlk:char/ronova/cat_tp with storage rlk:rn cat
scoreboard players operation #t2 tmp = #t1 tmp
scoreboard players operation #t2 tmp %= #c10 tmp
execute if score #t2 tmp matches 0 run function rlk:char/ronova/cat_10
# 예전 식의 각(게임 시간 × 3 % 360): 아래 붉은 빛의 박자가 그대로이게
scoreboard players operation #t1 tmp *= #c3 tmp
scoreboard players operation #t1 tmp %= #c360 tmp
# 은은한 붉은 빛
scoreboard players operation #t2 tmp = #t1 tmp
scoreboard players operation #t2 tmp %= #c8 tmp
execute if score #t2 tmp matches 0 at @e[type=minecraft:item_display,tag=rlk_rncat_r,limit=1] run particle minecraft:dust{color:[0.9,0.12,0.22],scale:0.6} ~ ~ ~ 0.12 0.12 0.12 0 1
