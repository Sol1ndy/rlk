# (매크로 k) 검기 하나를 띄운다 (@s = 플레이어, at 몸 rotated ~ 0): k 1 첫 빗금 · 2 첫째와 수직인 빗금 · 3 세로. 표식(rlk_sk_wv)이 한 틱에 1.6칸씩 12틱 난다
$tag @e[tag=rlk_skh$(k)] remove rlk_skh$(k)
$execute positioned ^ ^1.1 ^0.8 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_sk_wv","rlk_sk_wn","rlk_sk_w$(k)"]}
execute positioned ^ ^1.1 ^0.8 run tp @e[type=minecraft:marker,tag=rlk_sk_wn] ~ ~ ~ ~ 0
# 고른 적이 있으면 그쪽으로
execute if entity @e[tag=rlk_sk_tg,limit=1] as @e[type=minecraft:marker,tag=rlk_sk_wn] at @s facing entity @e[tag=rlk_sk_tg,limit=1] feet run tp @s ~ ~ ~ ~ 0
scoreboard players set @e[type=minecraft:marker,tag=rlk_sk_wn] skL 12
$execute as @e[type=minecraft:marker,tag=rlk_sk_wn] at @s run function rlk:player/sk/fx/wv_$(k)
# 바로 앞의 적은 떠난 틱에 맞는다
scoreboard players set #wvE sk 0
execute as @e[type=minecraft:marker,tag=rlk_sk_wn] at @s run function rlk:player/sk/wave/scan
execute if score #wvE sk matches 1 as @e[type=minecraft:marker,tag=rlk_sk_wn] at @s run function rlk:player/sk/wave/end
tag @e[type=minecraft:marker,tag=rlk_sk_wn] remove rlk_sk_wn
