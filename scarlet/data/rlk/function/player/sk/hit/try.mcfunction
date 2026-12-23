# 거리 안의 적 하나 (@s = 적, at @s; player/sk/hit/thrust · lance · slash · round · kick): 치는 방향에서 #skA(0.01도) 안이면 맞는다. 몸에 붙은 적(1.6칸)은 방향을 보지 않는다
function rlk:combat/melee_front
execute if score #meleeDelta tmp matches ..-1 run scoreboard players operation #meleeDelta tmp *= #neg1 tmp
execute if score #meleeDelta tmp > #skA sk unless entity @e[tag=rlk_melee_origin,distance=..1.6] run return 0
function rlk:player/sk/hit/on
