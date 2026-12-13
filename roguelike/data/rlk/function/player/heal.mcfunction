# 체력 회복 (@s = 플레이어, 입력: #heal tmp). 생명의 계약이 있으면 그것부터 깎는다
# round D (레인 DS): 사망 연출 중에는 회복하지 않는다(체력 0 그대로; 아이템의 치유 훅도 돌지 않음)
execute if score @s dthP matches 1.. run return 0
function rlk:items/hook/on_heal
execute if score #heal tmp matches ..0 run return 0
execute if score @s bol matches 1.. run function rlk:player/bol/absorb
scoreboard players operation @s curHealth += #heal tmp
execute if score @s curHealth > @s maxHealth run scoreboard players operation @s curHealth = @s maxHealth
