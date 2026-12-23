# 수련 검객 매 틱 (@s = 검객, at @s; flow/tick 이 박자 멈춤 밖에서, 살아 있는 플레이어가 있을 때만). 멈춰 선 추격 좀비도 이 시계로 벤다
# (flow/tr/ch). 타격 시계 flTk:
#   음수 = 쉼(올라감) · 0 = 기다림(몸이 3.5칸 안이면 시작) · 1 ~ 20 = 한 번의 타격:
#   1 · 5 · 9 조용한 예고(갑옷 소리 · 칼 둘레 빛; 텔레그래프 규칙 12틱 이상), 8 노란 섬광(패링 불가 검객; 맞기 12틱 전),
#   13 흰 · 금빛 패링 신호(패링 되는 검객; 맞기 7틱 전), 17 휘두르기, 20 타격(flow/tr/hit) → 쉼 30틱(우두머리 24틱).
# 13틱까지는 몸 쪽으로 돈다. 그로기(rlk_bal_grog) 동안은 서 있기만, 끝난 뒤 20틱 쉼. 경직은 무시(맞아도 타격이 끊기지 않음).
# 넘어져 있는 동안(mob/kd, 베타 스킬)은 아무것도 하지 않는다
execute if score @s kdT matches 1.. run return 0
execute if entity @s[tag=rlk_bal_grog] run return run scoreboard players set @s flTk -20
execute if score @s flTk matches ..13 facing entity @e[tag=rlk_body,limit=1] feet run tp @s ~ ~ ~ ~ 0
execute if score @s flTk matches ..-1 run return run scoreboard players add @s flTk 1
execute if score @s flTk matches 0 unless entity @e[tag=rlk_body,distance=..3.5,limit=1] run return 0
scoreboard players add @s flTk 1
execute if score @s flTk matches 1 run function rlk:flow/tr/tell
execute if score @s flTk matches 5 run function rlk:flow/tr/tell
execute if score @s flTk matches 9 run function rlk:flow/tr/tell
execute if score @s flTk matches 8 if entity @s[tag=rlk_fl_np] run function rlk:flow/tr/warn
execute if score @s flTk matches 13 unless entity @s[tag=rlk_fl_np] run function rlk:flow/tr/cue
execute if score @s flTk matches 17 run swing @s mainhand whack 6
execute if score @s flTk matches 20.. run function rlk:flow/tr/hit
