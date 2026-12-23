# Thin bar under the HP bar: #buSub / #buSubMax in colour #buSubCol.
scoreboard players set #len bu 200
function rlk:bossui/space_neg
execute if score #buSub bu matches ..-1 run scoreboard players set #buSub bu 0
execute if score #buSub bu > #buSubMax bu run scoreboard players operation #buSub bu = #buSubMax bu
scoreboard players operation #sf bu = #buSub bu
scoreboard players operation #sf bu *= #bar bu
scoreboard players operation #sf bu /= #buSubMax bu
execute if score #buSub bu matches 1.. if score #sf bu matches ..0 run scoreboard players set #sf bu 1
scoreboard players operation #se bu = #bar bu
scoreboard players operation #se bu -= #sf bu
scoreboard players operation #len bu = #sf bu
execute if score #buSubCol bu matches 1 run function rlk:bossui/run_sub {col:"#C58BFF"}
scoreboard players operation #len bu = #se bu
function rlk:bossui/run_sub {col:"#1E1E22"}
execute if score #buSubSeg bu matches 5 run data modify storage rlk:bu line append value {text:"",font:"rlk:bossbar",color:"white"}
