# 한 바퀴의 큰 베기 (13틱): 둘레 5.5칸
function rlk:player/sk/fx/b1_h
scoreboard players operation #co sk = #c51 sk
scoreboard players set #kb sk 460
scoreboard players set #dn sk 3
function rlk:player/sk/hit/ring
execute if score #skHit sk matches 1.. run scoreboard players set @s pmHs 2
