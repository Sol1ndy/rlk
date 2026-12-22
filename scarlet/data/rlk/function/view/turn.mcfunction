# 몸(아바타)은 가는 쪽(#tg view: view/dir_at)을 그 틱에 바로 본다 (@s = 플레이어). 닷지 · 평타 · 가드는 늘 지금 가는 쪽에서 시작한다.
# 보이는 몸(리그)은 뒤따라 자연스럽게 돈다: char/motion/turn 이 보이는 각도 pmYaw 를 틱마다 조금씩 돌린다(되돌아설 때는 발을 딛고 도는 동작)
execute unless score @s pmYV matches 1 run function rlk:view/turn_from
# 보이는 몸이 더 돌아야 하는 각도(× 0.01도, −18000 ~ 18000)
scoreboard players operation #tr view = #tg view
scoreboard players operation #tr view -= @s pmYaw
execute if score #tr view matches 18000.. run scoreboard players remove #tr view 36000
execute if score #tr view matches ..-18001 run scoreboard players add #tr view 36000
execute store result storage rlk:view tr.y double 0.01 run scoreboard players get #tg view
function rlk:view/turn_go with storage rlk:view tr
