# 패턴 33 칼과 빈손: 30틱
scoreboard players set #rdfS tmp 0
execute facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~90 0 positioned ^ ^ ^10 if entity @s[distance=..14.142] run scoreboard players set #rdfS tmp 1
execute if score #rdfS tmp matches 0 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_sw","rlk_rd_f3","rlk_rd_fv","rlk_rd_b30","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[1.377f,2.0046f,1.4757f],left_rotation:[0.1797f,0.5433f,0.723f,-0.3871f],scale:[0.6703f,0.6703f,0.6703f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/dart"}},data:{w:2,n:{item:{count:2},data:{w:1,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
execute if score #rdfS tmp matches 1 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_sw","rlk_rd_f3","rlk_rd_fv","rlk_rd_b30","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[1.377f,2.0046f,1.4757f],left_rotation:[0.3397f,0.1425f,0.8931f,-0.2583f],scale:[0.6703f,0.6703f,0.6703f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/dart"}},data:{w:2,n:{item:{count:2},data:{w:1,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
execute rotated ~ 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_b30] ~ ~ ~ ~ ~
function rlk:boss/raiden/fx/e/p3/trail
execute at @s rotated as @s rotated ~ 0 positioned ^0.39 ^1.57 ^1.84 run function rlk:boss/raiden/fx/snd/zap
execute at @s rotated as @s rotated ~ 0 positioned ^0.39 ^1.07 ^1.84 run function rlk:boss/raiden/fx/p/arc {r:7}
function rlk:boss/raiden/ally/ask
execute if score #alG rdm matches 1 run function rlk:boss/raiden/p/p3_empty/open/a3
execute if score #alG rdm matches 1 run function rlk:boss/raiden/p/p3_empty/show/a3
