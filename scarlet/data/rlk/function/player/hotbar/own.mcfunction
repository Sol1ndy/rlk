# 핫바에 든 팩의 것이 아닌 아이템을 인벤토리의 빈칸으로 옮긴다 (@s = 플레이어; player/hotbar/place). 옮긴 칸은 같은 틱에 무기로 채워진다. 인벤토리가 가득 차
# 있으면 1~8번은 그대로 둔다: 공격 · 우클릭은 손에 든 것을 보지 않고(combat/on_attack · rclick_do) 스킬 번호는 칸의 번호로 읽는다(player/sk/in/slot_n)
execute if items entity @s hotbar.0 *[!minecraft:custom_data~{rlk_ui:{}}] run function rlk:player/hotbar/move {s:"hotbar.0"}
execute if items entity @s hotbar.1 *[!minecraft:custom_data~{rlk_ui:{}}] run function rlk:player/hotbar/move {s:"hotbar.1"}
execute if items entity @s hotbar.2 *[!minecraft:custom_data~{rlk_ui:{}}] run function rlk:player/hotbar/move {s:"hotbar.2"}
execute if items entity @s hotbar.3 *[!minecraft:custom_data~{rlk_ui:{}}] run function rlk:player/hotbar/move {s:"hotbar.3"}
execute if items entity @s hotbar.4 *[!minecraft:custom_data~{rlk_ui:{}}] run function rlk:player/hotbar/move {s:"hotbar.4"}
execute if items entity @s hotbar.5 *[!minecraft:custom_data~{rlk_ui:{}}] run function rlk:player/hotbar/move {s:"hotbar.5"}
execute if items entity @s hotbar.6 *[!minecraft:custom_data~{rlk_ui:{}}] run function rlk:player/hotbar/move {s:"hotbar.6"}
execute if items entity @s hotbar.7 *[!minecraft:custom_data~{rlk_ui:{}}] run function rlk:player/hotbar/move {s:"hotbar.7"}
execute if items entity @s hotbar.8 *[!minecraft:custom_data~{rlk_ui:{}}] run function rlk:player/hotbar/move {s:"hotbar.8"}
