# 막기를 설 수 있는가 (@s = 플레이어; player/def/hold, F 를 누르고 있음). 매 틱 다시 보므로, 끊은 것(공격 · 닷지 · 스킬 · 넉다운 · 컷신 · 사망)이 끝나면 스스로 다시 선다. 패링의 창은 새로 누를 때만 열린다
execute if score @s dead matches 1 run return 0
execute if score @s dthP matches 1.. run return 0
execute if entity @s[tag=rlk_mb_camh] run return 0
# 스킬 · 넉다운 · 장면의 잠금
execute if score @s pmMoveLock matches 1 run return 0
execute if score @s dashMoveT matches 1.. run return 0
execute if score #dgDr cb matches 1.. run return 0
# 돌아온 직후의 아직 믿지 않는 입력(view/input_check)
execute if score #inStale view matches 1 run return 0
# 평타(1 ~ 4)와 닷지(8 ~ 10 · 12)는 그 동작이 이동 키에 길을 내주는 틱(pmOut)까지. #gdT = 이 틱에 보일 자세의 틱
scoreboard players operation #gdT view = @s pmTick
scoreboard players add #gdT view 1
execute if score @s pmClip matches 1..4 if score #gdT view < @s pmOut run return 0
execute if score @s pmClip matches 8..10 if score #gdT view < @s pmOut run return 0
execute if score @s pmClip matches 12 if score #gdT view < @s pmOut run return 0
scoreboard players set #gdO view 1
