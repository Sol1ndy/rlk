# 큰 가로 베기 (13틱)
function rlk:player/sk/fx/s2_h
scoreboard players operation #co sk = #c21 sk
scoreboard players set #kb sk 380
function rlk:player/sk/hit/slash
execute if score #skHit sk matches 1.. run scoreboard players set @s pmHs 2
