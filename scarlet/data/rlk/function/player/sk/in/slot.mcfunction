# 손에 든 칸의 번호 → #ix (단축 바 슬롯 번호; @s = 플레이어). custom_data rlk_ui 의 sk = 1 ~ 4번 칸, n = 8 · 9번 칸(player/hotbar/fill · char/weapon_item). 5 ~ 7번은 모두 5
scoreboard players set #ix sk 5
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{sk:1}}] run return run scoreboard players set #ix sk 1
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{n:9}}] run return run scoreboard players set #ix sk 9
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{sk:2}}] run return run scoreboard players set #ix sk 2
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{sk:3}}] run return run scoreboard players set #ix sk 3
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{sk:4}}] run return run scoreboard players set #ix sk 4
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{n:8}}] run return run scoreboard players set #ix sk 8
