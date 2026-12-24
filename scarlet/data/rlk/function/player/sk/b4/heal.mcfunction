# 최대 체력의 #heal tmp / 1000 을 되찾는다 (@s = 플레이어; player/sk/b4/h · h_end). 몇 명을 맞혔든 타격 한 번에 한 번
# 체력 1 에 못 미치는 나머지(#hlR sk)는 다음 타격으로 넘긴다: 다 맞혔을 때의 합이 꼭 맞는다
scoreboard players operation #heal tmp *= @s maxHealth
scoreboard players operation #heal tmp += #hlR sk
scoreboard players operation #hlR sk = #heal tmp
scoreboard players operation #heal tmp /= #1000 tmp
scoreboard players operation #hlR sk %= #1000 tmp
function rlk:player/heal
