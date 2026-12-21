# round D (레인 DS): 사망 연출 중에는 우클릭 동작 없음
execute if score @s dthP matches 1.. run return 0
# @s = 플레이어, at @s. 우클릭: 무기(핫바 0번) = 닷지. scarlet/ 팩에는 원소전투 스킬 · 원소폭발 칸이 없다
# F(양손 바꾸기)와 같은 틱의 우클릭: 들고 있던 칸의 아이템이 왼손에 넘어가 있다(player/hotbar/tick 이 이 틱 안에 되돌림) → 왼손의
# 아이템으로 같은 동작(combat/rclick_off; 웅크린 Shift+F 는 패링이 아니므로 그대로 둠)
execute unless items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{}}] if items entity @s weapon.offhand *[minecraft:custom_data~{rlk_ui:{}}] unless score @s sneakT matches 1.. run return run function rlk:combat/rclick_off
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{role:"attack"}}] at @e[tag=rlk_body,limit=1] run function rlk:player/dash
