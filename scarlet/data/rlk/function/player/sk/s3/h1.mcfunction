# 공중제비 차기 (13틱): 실드를 두 칸 깎는다
function rlk:player/sk/fx/s3_h
scoreboard players operation #co sk = #c31 sk
scoreboard players set #kb sk 200
scoreboard players set #sh sk 2
function rlk:player/sk/hit/kick
execute if score #skHit sk matches 1.. run scoreboard players set @s pmHs 2
