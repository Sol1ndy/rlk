# 맵이 다 지어짐 (@s = 플레이어; flow/hold/tick · flow/on_field_built · flow/on_join): 대기 칸과 그 청크 고정을 걷고 스폰 공터로(flow/intro)
scoreboard players set #flHold fl 0
execute if score #flCage fl matches 1 in minecraft:overworld run fill 899 259 600 903 264 604 minecraft:air
scoreboard players set #flCage fl 0
execute if score #flCf fl matches 1 in minecraft:overworld run forceload remove 901 602
scoreboard players set #flCf fl 0
scoreboard players set @s hudHold 0
function rlk:flow/arena/plane_done
function rlk:flow/intro
