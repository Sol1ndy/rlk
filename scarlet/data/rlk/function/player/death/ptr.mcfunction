# 가상 마우스 포인터 (@s = 플레이어; 사망 공간에서 화면이 걷힌 뒤로 매 틱: p2). 지난 틱부터 시선이 움직인 만큼 포인터를 옮긴다.
# #ptX · #ptY tmp = 화면 한가운데에서 오른쪽 · 아래로 간 거리. 단위는 시선 1/100도이고, 1도 = 화면 높이의 0.86%(tools/build_fade.py 의 PTR_PER_DEG).
# 화면은 시선을 돌려도 움직이지 않고, 여기서 정한 자리와 지금 이 화면의 시선으로 리소스팩의 셰이더가 포인터를 그린다(틱 사이에도 부드럽게).
# 숫자들은 tools/build_fade.py 와 맞아야 한다(그 생성기가 볼 때마다 견준다)
# 좌우: 시선은 180도에서 -180도로 넘어가므로 가까운 쪽으로 센다. 휘두르는 중이면 지난 틱에 돈 각도의 절반(#ptV tmp)만큼 그쪽으로 치우쳐 센다:
# 마우스가 빠르면 한 틱에 180도를 넘게 돈다
execute store result score #ptN tmp run data get entity @s Rotation[0] 100
scoreboard players operation #ptD tmp = #ptN tmp
scoreboard players operation #ptD tmp -= #ptYaw tmp
scoreboard players operation #ptYaw tmp = #ptN tmp
scoreboard players operation #ptD tmp -= #ptV tmp
execute if score #ptD tmp matches 18001.. run scoreboard players remove #ptD tmp 36000
execute if score #ptD tmp matches ..-18001 run scoreboard players add #ptD tmp 36000
scoreboard players operation #ptD tmp += #ptV tmp
scoreboard players operation #ptV tmp = #ptD tmp
scoreboard players operation #ptV tmp /= #2 tmp
scoreboard players operation #ptX tmp += #ptD tmp
# 위아래
execute store result score #ptN tmp run data get entity @s Rotation[1] 100
scoreboard players operation #ptY tmp += #ptN tmp
scoreboard players operation #ptY tmp -= #ptPit tmp
scoreboard players operation #ptPit tmp = #ptN tmp
# 화면(16:9)의 가장자리에서 멈춘다(오른쪽 · 아래는 화살표가 다 보이는 데서). 가장자리에서 되돌리면 진짜 포인터처럼 바로 돌아온다: 넘어간 만큼은
# 시선만 앞서간 것으로 친다. 좌우로 앞서간 것은 #ptA tmp 에 모은다(몇 바퀴를 돌아도 한 바퀴로 접지 않는다: 접는 틱에 표시의 보간이 그 사이의 각도를
# 모두 지나가 포인터가 화면을 가로질러 번쩍인다)
scoreboard players operation #ptA tmp += #ptX tmp
execute if score #ptX tmp matches 10079.. run scoreboard players set #ptX tmp 10078
execute if score #ptX tmp matches ..-10374 run scoreboard players set #ptX tmp -10373
scoreboard players operation #ptA tmp -= #ptX tmp
# 위아래로 앞서간 것은 #ptUp tmp 에 1도 단위로(셰이더에 불투명도로 알려 준다)
scoreboard players set #ptE tmp 0
execute if score #ptY tmp matches 5468.. run scoreboard players operation #ptE tmp = #ptY tmp
execute if score #ptE tmp matches 1.. run scoreboard players remove #ptE tmp 5368
execute if score #ptY tmp matches ..-5935 run scoreboard players operation #ptE tmp = #ptY tmp
execute if score #ptE tmp matches ..-1 run scoreboard players add #ptE tmp 5934
scoreboard players operation #ptE tmp /= #100 tmp
scoreboard players operation #ptUp tmp += #ptE tmp
scoreboard players operation #ptE tmp *= #100 tmp
scoreboard players operation #ptY tmp -= #ptE tmp
# 표시에 적는다: 벽 앞의 자리(가로 · 세로), 눈 쪽으로 나온 거리 = 좌우로 앞서간 각도, 불투명도 = 위아래로 앞서간 각도.
# 가로 자리에는 앞으로 돌 만큼(이 틱에 돈 각도의 1.5배)을 더해 적는다: 셰이더는 이 자리 뒤로 시선이 돈 각도를 가까운 쪽으로 세므로(180도까지), 빠르게
# 휘두를 때는 곧 있을 자리에서 세어야 반대쪽으로 잘못 세지 않는다. 그리는 자리는 이 값에 따라 달라지지 않는다
scoreboard players operation #ptD tmp += #ptV tmp
scoreboard players operation #ptD tmp += #ptX tmp
data modify storage rlk:death ptr set value {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,0f,0f]}}
execute store result storage rlk:death ptr.transformation.translation[0] float 0.000744 run scoreboard players get #ptD tmp
execute store result storage rlk:death ptr.transformation.translation[1] float -0.000744 run scoreboard players get #ptY tmp
execute store result storage rlk:death ptr.transformation.translation[2] float 0.00001 run scoreboard players get #ptA tmp
scoreboard players operation #ptE tmp = #ptUp tmp
scoreboard players add #ptE tmp 216
execute store result storage rlk:death ptr.text_opacity byte 1 run scoreboard players get #ptE tmp
# 바뀐 것이 있을 때만 보낸다: 같은 값에 보간 시작만 다시 보내면 클라이언트가 마지막으로 바뀐 만큼을 틱마다 되풀이해, 가장자리에서 돌아온 포인터가
# 가만히 있어도 떨린다
execute store success score #ptS tmp run data modify storage rlk:death ptr0 set from storage rlk:death ptr
execute if score #ptS tmp matches 1 as @e[type=minecraft:text_display,tag=rlk_dth_ptr,limit=1] run data modify entity @s {} merge from storage rlk:death ptr
