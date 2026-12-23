# 빠른 한 바퀴 베기 (4틱): 둘레 4.2칸. 치던 것을 끊고 비틀거리게 한다
function rlk:player/sk/fx/b3_h
scoreboard players operation #co sk = #c53 sk
scoreboard players set #kb sk 300
function rlk:player/sk/hit/spin
execute if score #skHit sk matches 1.. run scoreboard players set @s pmHs 1
