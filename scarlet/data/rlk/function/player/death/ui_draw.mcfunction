# 사망 공간의 글 · 버튼 (@s = 플레이어). 벽면 z 9.92 (플레이어의 눈 120.5 196.62 3.5 에서 6.42칸): 위 「사망했습니다!」(눈높이 +19~24°),
# 아래 가운데 「돌아가기」(-19°), 그 앞의 가상 마우스 포인터(player/ptr/* 가 시선대로 옮긴다). 카메라가 이 방 안에 있는 동안 리소스팩이 여기의 모든
# 것을 이 눈에서 정면(시야각 70도)을 본 그대로 그린다(tools/build_fade.py 의 room.glsl): 시선을 돌려도 화면은 그대로이고 포인터만 움직인다.
# 버튼의 자리나 크기를 바꾸면 player/death/ui_tick 의 판정 자리도 바꾼다.
# scarlet/ 팩: 사파이어 부활 자리였던 「각성」 버튼은 지웠다(부활 체계가 없다). 좌클릭을 받을 인터랙션(rlk_dth_int)이 플레이어의 눈을 감싼다
# (player/death/p2 가 읽음). 눈앞의 입력 실드는 시선을 한 틱 늦게 따라가서 빠르게 돌리며 누른 클릭을 놓치고, 개발자 모드에는 없다
kill @e[tag=rlk_dth]
# 검은 안감(12-13c, 사용자: 「night vision때문에 검은 화면이라는 느낌이 안나고 콘크리트의 텍스쳐가 보여」): 팩이 늘 걸어 두는 야간 투시는 모든 밝기를
# 끝까지 올려 검은 콘크리트의 질감이 보인다. RGB 0 인 텍스처의 얇은 판 여섯 장(리소스팩 rlk:fade/room, tools/build_fade.py)을 방 안쪽 면 0.01칸 앞에
# 둔다: 가운데 120.5 195.5 5.5, 크기 12.98 × 12.98 × 8.98(생성기의 ROOM_SIZE 와 같아야 함). 남쪽 판의 앞면은 z 9.96 — 글 · 버튼 면(z 9.92)의 뒤
execute in minecraft:overworld run summon minecraft:item_display 120.5 195.5 5.5 {Tags:["rlk_dth","rlk_dth_bg"],item:{id:"minecraft:black_concrete",count:1,components:{"minecraft:item_model":"rlk:fade/room"}},item_display:"none",brightness:{sky:0,block:0},view_range:4f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[12.98f,12.98f,8.98f],right_rotation:[0f,0f,0f,1f]}}
execute in minecraft:overworld run summon minecraft:text_display 120.5 198.8 9.92 {Tags:["rlk_dth","rlk_dth_ttl"],Rotation:[180f,0f],brightness:{sky:15,block:15},alignment:"center",background:0,shadow:1b,line_width:400,text:{text:"사망했습니다!",color:"#E0483C",bold:true},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[2.6f,2.6f,2.6f]}}
execute in minecraft:overworld run summon minecraft:text_display 120.5 194.21 9.92 {Tags:["rlk_dth","rlk_dth_btn","rlk_dth_b2"],Rotation:[180f,0f],brightness:{sky:15,block:15},alignment:"center",background:-1608507352,line_width:400,text:{text:" 돌아가기 ",color:"#F0F0F0"},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.6f,1.6f,1.6f]}}
# 포인터: 눈의 바로 앞(z 만 6.2칸 앞)에 두면 화면 한가운데다. 셰이더가 알아보는 표시는 색의 붉은 값이다: 그림자(250)가 포인터이고 글자 자신(249)은 그리지 않는다
# (그림자 색에 숫자를 실을 수 있다: player/ptr/show). 처음의 그림자 색 0 은 투명이다: player/ptr/show 가 처음 적는 틱부터 보인다(그 전에는 시선이
# 아직 정해진 방향이 아니다). see_through 라서 늘 버튼과 글의 위에 그려진다
data remove storage rlk:ptr was
execute in minecraft:overworld run summon minecraft:text_display 120.5 196.62 9.7 {Tags:["rlk_dth","rlk_ptr"],Rotation:[180f,0f],see_through:1b,background:0,text_opacity:-126b,text:{text:"\ue111",font:"rlk:death",color:"#F9FFFF",shadow_color:0}}
execute in minecraft:overworld run summon minecraft:interaction 120.5 194.6 3.5 {Tags:["rlk_dth","rlk_dth_int"],width:3f,height:4f,response:0b}
scoreboard players set #dthHov tmp 0
