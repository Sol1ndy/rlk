# 핫바 잠금 (@s = 플레이어, at @s)
# F(양손 바꾸기)로 UI 아이템이 오프핸드에 오면 회수(패링은 rlk:tick 맨 앞의 player/def/input → player/f_key 가 이미 받음)
execute if items entity @s weapon.offhand *[minecraft:custom_data~{rlk_ui:{}}] run item replace entity @s weapon.offhand with air
# 개발자 모드가 아니면 고정 UI 유지
execute unless score @s devMode matches 1 run function rlk:player/hotbar/place
# 개발자 모드에서는 왼손의 채움 아이템(player/hotbar/fill)도 치운다: 왼손에 블록을 들 수 있게
execute if score @s devMode matches 1 if items entity @s weapon.offhand *[minecraft:custom_data~{rlk_off:1b}] run item replace entity @s weapon.offhand with air
