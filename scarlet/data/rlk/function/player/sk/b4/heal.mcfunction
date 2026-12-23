# 최대 체력의 #heal tmp %를 되찾는다 (@s = 플레이어; player/sk/b4/h · h_end). 몇 명을 맞혔든 타격 한 번에 한 번
scoreboard players operation #heal tmp *= @s maxHealth
scoreboard players operation #heal tmp /= #100 tmp
function rlk:player/heal
