# 검광 한 번 (28 ~ 55틱에 열 번): 둘레 9칸. 적에게 닿으면 체력을 조금 되찾는다
scoreboard players operation #co sk = #c54 sk
function rlk:player/sk/hit/storm
scoreboard players operation #heal tmp = #hl1 sk
execute if score #skHit sk matches 1.. run function rlk:player/sk/b4/heal
