# 최대 체력의 #heal tmp / 10000 을 되찾는다 (@s = 플레이어; player/sk/b4/h · h_end). 몇 명을 맞혔든 타격 한 번에 한 번
# 체력 1 에 못 미치는 나머지(#hlR sk)는 다음 타격으로 넘긴다: 다 맞혔을 때의 합이 꼭 맞는다
scoreboard players operation #heal tmp *= @s maxHealth
scoreboard players operation #heal tmp += #hlR sk
scoreboard players operation #hlR sk = #heal tmp
scoreboard players operation #heal tmp /= #c10000 view
scoreboard players operation #hlR sk %= #c10000 view
function rlk:player/heal
