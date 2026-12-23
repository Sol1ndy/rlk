# 손에 든 칸의 스킬 번호 → #slot (@s = 플레이어; custom_data rlk_ui.sk, player/hotbar/fill · char/weapon_item). 5 ~ 9번 칸은 0
scoreboard players set #slot sk 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{sk:1}}] run return run scoreboard players set #slot sk 1
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{sk:2}}] run return run scoreboard players set #slot sk 2
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{sk:3}}] run return run scoreboard players set #slot sk 3
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{sk:4}}] run return run scoreboard players set #slot sk 4
