# 길에서 홍련이 하는 조작법의 말, 한 틱 (@s = 살아 있는 플레이어, at @s; flow/tick 이 공터보다 먼저, 이야기 4 · 단계 1 ~ 4 이고 흰 방에 가 있지 않을 때). 글과 때의 표는 flow/ls/table
# #lsD 말한 마지막 줄(쓰러지거나 나갔다 와도 그대로다. 0 으로 돌리는 것은 flow/ls/off 뿐) · #lsT 그 줄을 읽을 틱의 나머지(그동안 그녀가 플레이어를 본다: flow/cp/gaze) · #lsA #lsG 이 공터의 줄은 #lsA 다음부터 #lsG
# 까지(flow/zone/load) · #lsH 1 이 공터의 줄을 다 말하고 거의 읽을 때까지: 적은 앞에 서서 기다리고(flow/tr/first · turn) 공터 4 는 싸움이 시작되지 않는다(flow/zone/wait)
# 앞 공터의 줄은 한 것으로 친다(그 공터부터 시작한 시험 · 앞의 판에서 하던 세계)
execute if score #lsD fl < #lsA fl run scoreboard players operation #lsD fl = #lsA fl
execute if score #lsT fl matches 1.. run scoreboard players remove #lsT fl 1
scoreboard players set #lsH fl 0
execute if score #lsD fl < #lsG fl run scoreboard players set #lsH fl 1
execute if score #lsT fl matches 20.. run scoreboard players set #lsH fl 1
execute if score #lsT fl matches 1.. run return 0
execute if score #lsD fl >= #lsG fl run return 0
# 이 공터의 첫 줄은 때가 되었을 때, 그다음은 앞 줄을 읽는 대로 잇달아
execute if score #lsD fl = #lsA fl unless function rlk:flow/ls/due run return 0
function rlk:flow/ls/say
