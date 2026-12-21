scoreboard players operation #mapleEl itv = @s rxEl
scoreboard players operation #itAw itv > #mapleDur tmp
scoreboard players operation #mapleT itv = #mapleDur tmp
scoreboard players operation #itAw itv > #mapleCdT tmp
scoreboard players operation #mapleCd itv = #mapleCdT tmp
execute as @a[tag=player,limit=1] at @s unless score #k171 snd matches 1 run function rlk:snd/f182
