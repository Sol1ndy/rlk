# 닷지 키(바닐라 「달리기」)를 누른 틱 (@s = 플레이어, at @s; player/def/input). 우클릭 닷지(combat/rclick_do → player/dash)와 같은 닷지이고, 손에 든
# 칸을 가리지 않는다. 죽어 있거나 사망 연출 중, 연출 카메라에 잡혀 있는 동안(rlk_mb_camh)에는 없다. 재사용 대기 · 움직임 잠금(pmMoveLock)은 player/dash 가 본다
scoreboard players set @s spkP 1
execute if score @s dead matches 1 run return 0
execute if score @s dthP matches 1.. run return 0
execute if entity @s[tag=rlk_mb_camh] run return 0
# 개발자 모드(짓는 중의 질주 비행)에서는 무기를 들었을 때만(우클릭 닷지와 같음)
execute if score @s devMode matches 1 unless items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{role:"attack"}}] run return 0
# 닷지 방향(view/dash_dir)은 view/move 가 적어 둔 이동 방향을 읽는데, 이 함수는 이번 틱의 view/move 보다 먼저 돈다. 방향키와 닷지 키를 한 틱에
# 같이 누르면 지난 틱의 방향(또는 제자리 비틀기)이 되므로, 지금 눌린 방향키를 먼저 읽는다
execute unless entity @s[tag=rlk_body] run function rlk:view/move
execute at @e[tag=rlk_body,limit=1] run function rlk:player/dash
