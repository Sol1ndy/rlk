# 넷째 찌르기 (13틱): 맞은 적의 균형치를 한 칸 깎는다
function rlk:player/sk/fx/s1b_h
scoreboard players operation #co sk = #c14 sk
scoreboard players set #kb sk 460
scoreboard players set #bl sk 1
function rlk:player/sk/hit/thrust
execute if score #skHit sk matches 1.. run scoreboard players set @s pmHs 2
