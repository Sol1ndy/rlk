# 사망 공간으로 (@s = 플레이어; 1단계의 #dthRoom 틱, 화면은 다 검다)
# 방의 청크가 불러와져 있지 않으면(load 의 forceload 가 풀린 세계) 방을 건너뛰고 '돌아가기'의 결과로 바로: 버튼 없는 검은 화면에 남기지 않는다
execute in minecraft:overworld unless loaded 120 195 3 run return run function rlk:player/death/finish
# (12-13c: 발밑 기둥이 방벽이 아니면 — 처음이거나 12-13b 판이 지은 콘크리트 기둥 — 다시 짓는다)
execute in minecraft:overworld unless block 120 194 3 minecraft:barrier run function rlk:player/death/room_build
# 죽은 자리를 기억(rlk:death ret): 밖에서 되살렸을 때 플레이어를 돌려보낼 곳(player/death/leave)
execute store result storage rlk:death ret.x double 0.001 run data get entity @e[tag=rlk_body,limit=1] Pos[0] 1000
# (y 는 만분의 일까지: 흙길 · 카펫의 윗면(1/16 의 배수)을 버리면 블록 속으로 돌아와 바닥 아래로 빠진다)
execute store result storage rlk:death ret.y double 0.0001 run data get entity @e[tag=rlk_body,limit=1] Pos[1] 10000
execute store result storage rlk:death ret.z double 0.001 run data get entity @e[tag=rlk_body,limit=1] Pos[2] 1000
execute store result storage rlk:death ret.yaw float 0.01 run data get entity @s Rotation[0] 100
data modify storage rlk:death ret.dim set from entity @s Dimension
# 몸이 없으면(아바타가 밖에서 지워짐) 자리를 모르는 것으로: player/death/leave 가 flow/on_death 를 부르고 player/death/out 이 경기장 시작 자리로 보낸다(0 0 0 으로 보내지 않는다)
execute unless entity @e[tag=rlk_body,limit=1] run data remove storage rlk:death ret
# F5 의 받침에서 내려(view/ride_off 와 같되 제목은 지우지 않는다: 검은 화면이 떠 있다) 사망 공간의 받침으로. 여기서는 움직일 수 없다(player/death/seat)
function rlk:player/death/unseat
execute in minecraft:overworld run tp @s 120.5 196.55625 3.5 0 0
execute if entity @e[tag=rlk_av,limit=1] run function rlk:player/death/av_place
# 누운 채 쓰러졌으면 이 방에서는 다른 때와 같이 무릎 꿇은 자세로
function rlk:char/motion/death/kneel
# 조준점 표식도 함께(view/sync 와 같은 까닭): 두고 오면 죽은 자리의 청크와 함께 내려가고, 되살아난 곳이 멀면 새로 하나 더 생긴다
execute in minecraft:overworld run tp @e[tag=rlk_aim] 120.5 196.0 7.8
function rlk:player/death/ui_draw
function rlk:player/death/seat
# 시선을 포인터의 한가운데로 돌려놓는다(화면이 다 검은 이 틱에). 포인터는 화면이 걷히기 시작하는 틱에 나온다(player/death/p2)
function rlk:player/ptr/on
scoreboard players set @s hudHold 3
scoreboard players set @s dthP 2
scoreboard players add @s dthT 1
scoreboard players set @s vBig 3
function rlk:player/death/fade_hold
