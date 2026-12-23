# round D (레인 DS): 사망 연출 중에는 우클릭 동작 없음
execute if score @s dthP matches 1.. run return 0
# @s = 플레이어, at @s. 우클릭: 무기(핫바의 어느 칸이든) = 베타 스킬의 입력. 여기서는 신호(#rcI sk)만 남기고 player/sk/input 이 이 틱에 읽는다.
# 누르고 있으면 4틱마다 다시 온다
# E(양손 바꾸기)와 같은 틱의 우클릭: 들고 있던 칸의 아이템이 왼손에 넘어가 있다(player/hotbar/tick 이 이 틱 안에 되돌림) → 왼손의
# 아이템으로 같은 동작(combat/rclick_off)
execute unless items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{}}] if items entity @s weapon.offhand *[minecraft:custom_data~{rlk_ui:{}}] run return run function rlk:combat/rclick_off
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{role:"attack"}}] run scoreboard players set #rcI sk 1
