# 움직임의 첫 걸음을 물리보다 먼저 자리에 적어 이 틱에 화면으로 보낸다 (@s = 플레이어; view/move · halt). 26.3 서버의 한 틱은 함수 → 위치 보내기 → 물리
# 순서라, Motion 으로만 건 움직임은 다음 틱에야 나간다(누름에서 화면까지 한 틱이 더 걸림). 첫 걸음을 적어 두면 그 뒤의 걸음은 물리가 이어 가고
# 화면은 늘 한 틱 이르다. 벽 · 단차 · 떨어지기는 그대로 물리가 맡는다.
# 입력: #lx · #lz view = 마지막으로 보낸 자리(rlk:pos body = 앞 틱 끝의 자리)에서 갈 거리(칸 × 10000), #vJmp view 1 = 뛰는 틱, rlk:pos p = 지금 자리.
# 몸이 블록에 닿는 자리면 적지 않는다(물리에 맡김; view/lead_chk)
data modify storage rlk:pos q set from storage rlk:pos p
execute store result score #lq view run data get storage rlk:pos body[0] 10000
execute store result score #lt view run data get storage rlk:pos p[0] 10000
scoreboard players operation #lt view -= #lq view
execute unless score #lt view matches -10000..10000 run return 0
scoreboard players operation #lq view += #lx view
execute store result storage rlk:pos q[0] double 0.0001 run scoreboard players get #lq view
execute store result score #lq view run data get storage rlk:pos body[2] 10000
execute store result score #lt view run data get storage rlk:pos p[2] 10000
scoreboard players operation #lt view -= #lq view
execute unless score #lt view matches -10000..10000 run return 0
scoreboard players operation #lq view += #lz view
execute store result storage rlk:pos q[2] double 0.0001 run scoreboard players get #lq view
execute if score #vJmp view matches 1 run return run function rlk:view/lead_jump
function rlk:view/lead_put
# 흙길 · 진흙 · 반 블록에서 반 칸이 안 되는 턱 위로: 그 턱에 올라선 높이로 다시
execute if score #lok view matches 0 if score #lf view matches 4000.. run function rlk:view/lead_ledge
execute if score #lok view matches 1 run return 1
# 옮기지 못했으면 0.003칸만 올려 적는다(물리가 바로 내려놓는다): 몸을 돌리기만 하고 자리가 그대로인 틱에는 회전만 나가고, 클라이언트가 그것을 두 틱
# 멈춤으로 세어 그 뒤의 걸음이 내내 한 틱 늦는다
data modify storage rlk:pos q set from storage rlk:pos p
execute store result score #lq view run data get storage rlk:pos p[1] 10000
scoreboard players add #lq view 31
execute store result storage rlk:pos q[1] double 0.0001 run scoreboard players get #lq view
data modify entity @e[tag=rlk_av,limit=1] Pos set from storage rlk:pos q
