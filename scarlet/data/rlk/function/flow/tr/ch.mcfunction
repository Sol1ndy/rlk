# 길의 적 매 틱 (@s = 적 rlk_fl_ch, at @s; flow/tick 이 박자 멈춤 밖에서, 살아 있는 플레이어가 있을 때만). 바닐라 AI 로 몸(아바타)을 쫓다가, 몸이 2.6칸 안이고 땅에 서 있으면 멈춰(AI 끔 — 바닐라 근접이
# 닿는 약 2칸 안에 들기 전) 마주 선다(rlk_fl_hold). 몸이 3칸 넘게 멀어지면 다시 쫓는다. 베는 차례는 flow/tr/turn 이 준다: 시계 flTk 1 ~ 20 이 도는 동안은 한 번의 타격(flow/tr/tick), 음수면 쉼.
# 바닐라 공격력은 0 이라(flow/zone/k/**) 멈추기 전에 바닐라 근접이 닿아도 피해는 없다. 그로기 동안의 AI 는 균형치(bal/fam/noai_*)가 맡는다(표식은 그대로 둔다).
# 넘어져 있는 동안(mob/kd, 베타 스킬)은 쫓지도 치지도 않는다
execute if score @s kdT matches 1.. run return 0
execute if entity @s[tag=rlk_bal_grog] run return run scoreboard players set @s flTk -20
execute if score @s flTk matches 1.. run return run function rlk:flow/tr/tick
execute if score @s flTk matches ..-1 run scoreboard players add @s flTk 1
execute if score #flOne fl matches 1 if entity @s[tag=!rlk_fl_1] run return run function rlk:flow/tr/back
execute if entity @s[tag=rlk_fl_back] run function rlk:flow/tr/ch_go
execute unless entity @s[tag=rlk_fl_hold] if entity @e[tag=rlk_body,distance=..2.6,limit=1] if predicate rlk:on_ground run function rlk:flow/tr/ch_stop
execute if entity @s[tag=rlk_fl_hold] unless entity @e[tag=rlk_body,distance=..3,limit=1] run function rlk:flow/tr/ch_go
execute unless entity @s[tag=rlk_fl_hold] run return 0
# 서 있는 동안: 겹쳤으면 비켜 서고, 몸을 본다
function rlk:flow/tr/ch_side
execute at @s facing entity @e[tag=rlk_body,limit=1] feet run tp @s ~ ~ ~ ~ 0
