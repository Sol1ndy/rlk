# 둘째 빗금(X)이 맞힌다 (@s = 표식, at @s)
scoreboard players operation #co sk = #c42 sk
scoreboard players set #kb sk 260
scoreboard players set #far sk 1
execute as @a[tag=player,limit=1] run function rlk:player/sk/hit/roll
scoreboard players set #far sk 0
function rlk:player/sk/wave/as4
execute as @e[tag=rlk_mob,tag=!rlk_skh2,distance=..2.4] at @s run function rlk:player/sk/wave/on2
function rlk:player/sk/wave/as0
