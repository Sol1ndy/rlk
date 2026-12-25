# 가상 마우스 포인터를 표시(태그 rlk_ptr)에 적는다 (player/ptr/tick 과 이 틱의 #ptOn tmp 다음). 그림과 자리는 리소스팩의 셰이더가 이 숫자들로
# 그린다(tools/build_fade.py: 숫자들이 서로 맞는지 그 생성기가 견준다)
# 누를 것 위에 있으면(#ptOn tmp 1) 두 틱에 걸쳐 켜진 모습이 되고, 벗어나면 두 틱에 걸쳐 돌아온다: #ptLit tmp 0 ~ 2 → 불투명도 130 ~ 250
execute if score #ptOn tmp matches 1 if score #ptLit tmp matches ..1 run scoreboard players add #ptLit tmp 1
execute unless score #ptOn tmp matches 1 if score #ptLit tmp matches 1.. run scoreboard players remove #ptLit tmp 1
data modify storage rlk:ptr now set value {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,0f,0f]},text:{shadow_color:0}}
scoreboard players set #ptE tmp 60
execute if score #ptLit tmp matches 0 run scoreboard players set #ptE tmp 0
execute if score #ptLit tmp matches 2 run scoreboard players set #ptE tmp 120
scoreboard players add #ptE tmp 130
execute store result storage rlk:ptr now.text_opacity byte 1 run scoreboard players get #ptE tmp
# 벽 앞의 자리(가로 · 세로): 보간 때문에 0.1초쯤 전의 자리다. 셰이더는 여기서 지금의 끝까지 빛줄기를 긋는다(멈추면 저절로 사라진다). 눈 쪽으로 나온 거리 =
# 좌우로 앞서간 각도
execute store result storage rlk:ptr now.transformation.translation[0] float 0.0001 run scoreboard players get #ptX tmp
execute store result storage rlk:ptr now.transformation.translation[1] float -0.0001 run scoreboard players get #ptY tmp
execute store result storage rlk:ptr now.transformation.translation[2] float 0.00001 run scoreboard players get #ptA tmp
# 그림자 색 = 숫자 둘: 위아래로 앞서간 각도(초록 128 = 0도, 1도에 1), 앞으로 돌 만큼(이 틱에 돈 각도의 1.5배; 파랑 128 = 0도, 4도에 1). 셰이더는 표시의
# 자리 뒤로 시선이 돈 각도를 가까운 쪽으로 세므로(180도까지), 빠르게 휘두를 때는 곧 있을 자리에서 세어야 반대쪽으로 잘못 세지 않는다. 그리는 자리는 이
# 값에 따라 달라지지 않는다
scoreboard players operation #ptE tmp = #ptD tmp
scoreboard players operation #ptE tmp += #ptV tmp
scoreboard players operation #ptE tmp /= #400 tmp
execute if score #ptE tmp matches 128.. run scoreboard players set #ptE tmp 127
execute if score #ptE tmp matches ..-129 run scoreboard players set #ptE tmp -128
scoreboard players operation #ptN tmp = #ptUp tmp
scoreboard players operation #ptN tmp *= #256 tmp
scoreboard players operation #ptE tmp += #ptN tmp
scoreboard players remove #ptE tmp 360320
execute store result storage rlk:ptr now.text.shadow_color int 1 run scoreboard players get #ptE tmp
# 새 표시에는 보간 없이 바로 적는다(한가운데에서 날아오지 않게)
execute unless data storage rlk:ptr was run data modify storage rlk:ptr now.interpolation_duration set value 0
# 바뀐 것이 있을 때만 보낸다: 같은 값에 보간 시작만 다시 보내면 클라이언트가 마지막으로 바뀐 만큼을 틱마다 되풀이해, 가장자리에서 돌아온 포인터가
# 가만히 있어도 떨린다
execute store success score #ptS tmp run data modify storage rlk:ptr was set from storage rlk:ptr now
execute if score #ptS tmp matches 1 as @e[type=minecraft:text_display,tag=rlk_ptr,limit=1] run data modify entity @s {} merge from storage rlk:ptr now
