# 체력 회복 (@s = 플레이어, 입력: #heal tmp)
# round D (레인 DS): 사망 연출 중에는 회복하지 않는다(체력 0 그대로)
execute if score @s dthP matches 1.. run return 0
# 보스 전투 중: 치유 이벤트 · 받는 치유 배율(mboss/player_heal)
execute if score #mbLive mb matches 1 if score #heal tmp matches 1.. run function rlk:mboss/player_heal
execute if score #heal tmp matches ..0 run return 0
scoreboard players operation @s curHealth += #heal tmp
execute if score @s curHealth > @s maxHealth run scoreboard players operation @s curHealth = @s maxHealth
