# 되돌아오는 베기 (11틱)
function rlk:player/sk/fx/s2b_h
scoreboard players operation #co sk = #c22 sk
scoreboard players set #kb sk 380
function rlk:player/sk/hit/round
execute if score #skHit sk matches 1.. run scoreboard players set @s pmHs 2
