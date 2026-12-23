# 세로 검기가 맞힌다 (@s = 표식, at 표식 또는 1.8칸 위): 맞은 적은 넉다운
scoreboard players operation #co sk = #c43 sk
scoreboard players set #kb sk 200
scoreboard players set #dn sk 1
scoreboard players set #far sk 1
execute as @a[tag=player,limit=1] run function rlk:player/sk/hit/roll
scoreboard players set #far sk 0
function rlk:player/sk/wave/as4
execute as @e[tag=rlk_mob,tag=!rlk_skh3,distance=..2] at @s run function rlk:player/sk/wave/on3
function rlk:player/sk/wave/as0
