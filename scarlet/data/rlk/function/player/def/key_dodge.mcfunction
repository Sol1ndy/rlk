# 닷지 키(바닐라 「달리기」)를 누른 틱 (@s = 플레이어, at @s; player/def/input). 우클릭 닷지(combat/rclick_do → player/dash)와 같은 닷지이고, 손에 든
# 칸을 가리지 않는다. 죽어 있거나 사망 연출 중, 연출 카메라에 잡혀 있는 동안(rlk_mb_camh)에는 없다. 재사용 대기 · 움직임 잠금(pmMoveLock)은 player/dash 가 본다
scoreboard players set @s spkP 1
execute if score @s dead matches 1 run return 0
execute if score @s dthP matches 1.. run return 0
execute if entity @s[tag=rlk_mb_camh] run return 0
execute at @e[tag=rlk_body,limit=1] run function rlk:player/dash
