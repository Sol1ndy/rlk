# 지금 흰 방으로 갈 수 있나 → #wdMay tmp 1 · 0 (@s = 플레이어, at @s). 안 되는 때: 홍련전과 그 앞뒤의 장면 · 공터의 싸움 · 맵을 짓는 중 · 먼 이동을 기다리는
# 중 · 쓰러짐 · 연출 카메라 · 넉다운 · 스킬 · 퍼펙트 패링과 닷지의 박자 · 개발자 모드 · 관전 모드 · 다른 차원
scoreboard players set #wdMay tmp 0
execute if score #spOn mb matches 1 run return 0
execute if score #mbLive mb matches 1 run return 0
execute if score #spWait mb matches 1 run return 0
execute if score #flZs fl matches 1 run return 0
execute if score #flCl fl matches 1.. run return 0
execute if score #flHold fl matches 1 run return 0
execute if score #flGo fl matches 1 run return 0
execute if score #opP fl matches 1.. run return 0
execute unless score #fieldBuilt field matches 1 run return 0
execute if score @s dead matches 1 run return 0
execute if score @s devMode matches 1 run return 0
execute if entity @s[tag=rlk_mb_camh] run return 0
execute if entity @s[gamemode=spectator] run return 0
execute unless dimension minecraft:overworld run return 0
execute if score #kd sk matches 1.. run return 0
execute if score #id sk matches 1.. run return 0
execute if score #btK cb matches 1.. run return 0
execute unless entity @e[tag=rlk_av,limit=1] run return 0
scoreboard players set #wdMay tmp 1
