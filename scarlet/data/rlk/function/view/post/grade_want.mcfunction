# Internal: 플레이어가 선 자리와 경기장의 겉모습에 맞는 색을 #pgW view 에 적는다
scoreboard players set #pgW view 0
# 경기장과 그 앞(z 62 까지: 하늘의 시각이 자정에 닿는 자리, field/sky)
execute if entity @s[x=700,y=-64,z=-200,dx=360,dy=448,dz=262] run scoreboard players set #pgW view 1
# 나갈 때는 14칸 더 가야 바뀐다: 그 둘레를 서성여도 깜빡이지 않는다. 걷히는 중(3)이면 다 걷힌 뒤의 자리까지 그대로 둔다
execute if score #pgS view matches 1 if entity @s[x=700,y=-64,z=62,dx=360,dy=448,dz=14] run scoreboard players set #pgW view 1
execute if score #pgS view matches 3 if entity @s[x=700,y=-64,z=64,dx=360,dy=448,dz=50] run scoreboard players set #pgW view 3
execute if score #pgW view matches 1 if data storage rlk:mboss {look_hr_field:"crimson"} run scoreboard players set #pgW view 2
# 일심정토(경기장 rd_plane 의 상자): 골짜기 곁에 떨어져 있고, 검은 화면이나 장면을 지나서만 드나든다
execute if entity @s[x=192,y=190,z=352,dx=175,dy=60,dz=175] run scoreboard players set #pgW view 4
