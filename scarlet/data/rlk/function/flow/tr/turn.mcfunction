# 벨 차례 (실행자 없음; flow/tick, 공터에서 싸우는 동안 매 틱): 한 번에 하나가 #flBt fl 틱마다(공터마다 다르다: flow/zone/z1 ~ z4) 벤다. 앞에 와 선 적(rlk_fl_hold) 가운데 카메라가 보는 쪽 1.5칸 앞에서 가장
# 가까운 하나다: 화면에 보이는 적이 먼저 베고, 마주 선 적이 같은 박자로 이어 벤다(퍼펙트 패링이 한 적에게 쌓인다). 그로기에 빠진 적이 있는 동안과 홍련이 이 공터의 말을 하는 동안(#lsH)에는 아무도 베지 않는다
execute if score #flOne fl matches 1 if score #flTk fl matches 0 run function rlk:flow/tr/first
execute if score #flChT fl matches 1.. run scoreboard players remove #flChT fl 1
execute if score #flChT fl matches 1.. run return 0
execute if score #lsH fl matches 1 run return 0
execute if entity @e[tag=rlk_fl_ch,tag=rlk_bal_grog,limit=1] run return 0
execute as @a[tag=player,limit=1] at @e[tag=rlk_body,limit=1] rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 as @e[tag=rlk_fl_hold,scores={flTk=0},distance=..6,sort=nearest,limit=1] at @s run function rlk:flow/tr/go
