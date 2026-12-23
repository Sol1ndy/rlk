# round D (레인 DS): 사망 연출 중에는 우클릭 동작 없음
execute if score @s dthP matches 1.. run return 0
# @s = 플레이어, at @s. 우클릭 = 베타 스킬의 입력. 손에 무엇을 들었는지는 보지 않는다(핫바의 어느 칸이든, 빈칸 · 블록이어도; 패링 키와 같은 틱이라 무기가
# 왼손에 넘어가 있어도). 여기서는 신호(#rcI sk)만 남기고 player/sk/input 이 이 틱에 읽는다. 누르고 있으면 4틱마다 다시 온다
# 개발자 모드에서는 무기를 들었을 때만(블록을 놓는 우클릭)
execute if score @s devMode matches 1 unless items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{role:"attack"}}] run return 0
scoreboard players set #rcI sk 1
