# 플레이 화면의 색 (@s = 플레이어; 매 틱 player/tick). 경기장에서는 컷신과 같은 색으로 싸운다: 달밤의 경기장과 그 앞길 = 등장 장면의 밤(rlk:play_moon),
# 붉은 경기장 = 반격 · 엔딩 장면의 색(rlk:play_red; tools/post_fx/play.py), 일심정토 = 그곳 장면의 색(rlk:play_rd; tools/post_fx/opening.py). 자리나 겉모습이 바뀐 틱에만 갈아 끼운다.
# 걸린 것 #pgS view: 0 없음 · 1 달밤 · 2 붉은 들판 · 3 달밤이 걷히는 중 · 4 일심정토. 걸려야 할 것 #pgW view (view/post/grade_want).
# 연출 카메라에 잡혀 있는 동안은 그 장면의 색이 따로 있다: 잡히는 틱에 view/post/scene_in 이 빼고, 풀리는 틱에 view/post/clear 가 바로 다시 건다
execute if entity @s[tag=rlk_mb_camh] run return 0
function rlk:view/post/grade_want
execute if score #pgW view = #pgS view run return 0
# 앞길을 걸어 들어오고 나갈 때만 서서히 바뀐다. 그 밖에는 하늘과 땅의 색이 함께 바뀌는 틱이거나 검은 화면 아래다
execute if score #pgW view matches 1 if score #pgS view matches 0 if entity @s[x=700,y=-64,z=50,dx=360,dy=448,dz=30] run return run function rlk:view/post/grade_in
execute if score #pgW view matches 0 if score #pgS view matches 1 if entity @s[x=700,y=-64,z=75,dx=360,dy=448,dz=20] run return run function rlk:view/post/grade_out
function rlk:view/post/grade_now
