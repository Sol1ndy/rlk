# 추격 좀비 매 틱 (@s = 추격 좀비 rlk_fl_ch, at @s; flow/tick 이 박자 멈춤 밖에서, 살아 있는 플레이어가 있을 때만).
# 바닐라 AI 로 몸(아바타)을 쫓다가, 몸이 2.6칸 안이고 땅에 서 있으면 멈춰(AI 끔 — 바닐라 근접이 닿는 약 2칸 안에 들기 전) 수련 검객과 같은
# 타격 시계로 벤다(flow/tr/tick: 1 · 5 · 9 조용한 예고, 13 패링 신호, 17 휘두르기, 20 타격 — 텔레그래프 규칙 12틱 이상). 타격 뒤 쉼 30틱.
# 몸이 3칸 넘게 멀어지면(타격 중이 아닐 때) 다시 쫓는다(쉼은 쫓는 동안에도 줄어든다). 바닐라 공격력은 0 이라(flow/zone/k/ch) 멈추기 전에
# 바닐라 근접이 닿아도 피해는 없다. 그로기 동안의 AI 는 균형치(bal/fam/noai_*)가 맡는다(멈춤 표식 rlk_fl_hold 는 그대로 둠).
# 한 번에 하나씩 벤다: 한 좀비가 베기 시작하면 #flChT fl 26틱 동안 다른 좀비는 몸을 보며 기다린다(첫 공터에서 다섯이 한꺼번에 베어, 글을 읽고
# 서 있던 사람이 8초 만에 쓰러지던 것). 차례는 벤 횟수(flCt)가 가장 적은 좀비부터라 모두 돌아가며 벤다. 겹쳐 서면 옆으로 비켜 선다(flow/tr/ch_side)
# 넘어져 있는 동안(mob/kd, 베타 스킬)은 쫓지도 치지도 않는다
execute if score @s kdT matches 1.. run return 0
execute if score @s flTk matches 1.. run return run function rlk:flow/tr/tick
execute if entity @s[tag=rlk_bal_grog] run return run function rlk:flow/tr/tick
execute unless entity @s[tag=rlk_fl_hold] if entity @e[tag=rlk_body,distance=..2.6,limit=1] if predicate rlk:on_ground run function rlk:flow/tr/ch_stop
execute if entity @s[tag=rlk_fl_hold] unless entity @e[tag=rlk_body,distance=..3,limit=1] run function rlk:flow/tr/ch_go
execute if entity @s[tag=rlk_fl_hold] run function rlk:flow/tr/ch_side
execute if score @s flTk matches 0 run scoreboard players operation #flMin fl = @s flCt
execute if score @s flTk matches 0 run scoreboard players operation #flMin fl < @e[tag=rlk_fl_ch,tag=rlk_fl_hold,scores={flTk=0}] flCt
execute if score @s flTk matches 0 if score @s flCt > #flMin fl run scoreboard players set #flMin fl -1
execute if score #flChT fl matches 1.. run scoreboard players set #flMin fl -1
execute if entity @s[tag=rlk_fl_hold] if score @s flTk matches 0 if score #flMin fl matches -1 at @s facing entity @e[tag=rlk_body,limit=1] feet run return run tp @s ~ ~ ~ ~ 0
execute if entity @s[tag=rlk_fl_hold] if score @s flTk matches 0 run scoreboard players set #flChT fl 26
execute if entity @s[tag=rlk_fl_hold] if score @s flTk matches 0 run scoreboard players add @s flCt 1
execute if entity @s[tag=rlk_fl_hold] at @s run return run function rlk:flow/tr/tick
execute if score @s flTk matches ..-1 run scoreboard players add @s flTk 1
