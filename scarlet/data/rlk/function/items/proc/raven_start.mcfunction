scoreboard players operation #itAw itv > #ravenDur tmp
scoreboard players operation #ravenT itv = #ravenDur tmp
kill @e[tag=rlk_raven]
summon minecraft:item_display ~ ~2.4 ~ {Tags:["rlk_raven"],billboard:"center",teleport_duration:2,brightness:{sky:15,block:15},item:{id:"minecraft:feather",count:1},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.7f,0.7f,0.7f]}}
execute unless score #k180 snd matches 1 run function rlk:snd/f193
