# 마지막 큰 베기 (64틱): 맞은 적은 강제 넉다운
function rlk:player/sk/fx/b4_e
scoreboard players operation #co sk = #c55 sk
scoreboard players set #kb sk 600
scoreboard players set #dn sk 3
function rlk:player/sk/hit/storm
scoreboard players operation #heal tmp = #hl2 sk
execute if score #skHit sk matches 1.. run function rlk:player/sk/b4/heal
execute if score #skHit sk matches 1.. run scoreboard players set @s pmHs 3
