# 셋째 찌르기 (18틱): 들어갔으면 2틱 멈춘다
function rlk:player/sk/fx/s1_h3
scoreboard players operation #co sk = #c13 sk
scoreboard players set #kb sk 260
function rlk:player/sk/hit/thrust
execute if score #skHit sk matches 1.. run scoreboard players set @s pmHs 2
