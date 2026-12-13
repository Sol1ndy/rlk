# 사망 공간의 글 · 버튼 (@s = 플레이어). 벽면 z 9.92 (플레이어의 눈 120.5 196.62 3.5 에서 6.42칸): 위 「사망했습니다!」(눈높이 +19~24°),
# 아래 왼쪽 「각성」 · 오른쪽 「돌아가기」(-19°, 좌우 ±11.5°; 남쪽을 보므로 왼쪽이 +x). 표식(rlk_dth_k1 각성 · rlk_dth_k2 돌아가기, 버튼마다 셋)이
# 조준 판정 자리(player/death/ray). 개발자 모드는 눈앞 입력 실드가 없어서 좌클릭을 받을 인터랙션을 하나 둔다(player/death/ui_tick 이 읽음)
kill @e[tag=rlk_dth]
# 검은 안감(12-13c, 사용자: 「night vision때문에 검은 화면이라는 느낌이 안나고 콘크리트의 텍스쳐가 보여」): 팩이 늘 걸어 두는 야간 투시는 모든 밝기를
# 끝까지 올려 검은 콘크리트의 질감이 보인다. RGB 0 인 텍스처의 얇은 판 여섯 장(리소스팩 rlk:fade/room, tools/build_fade.py)을 방 안쪽 면 0.01칸 앞에
# 둔다: 가운데 120.5 195.5 5.5, 크기 12.98 × 12.98 × 8.98(생성기의 ROOM_SIZE 와 같아야 함). 남쪽 판의 앞면은 z 9.96 — 글 · 버튼 면(z 9.92)의 뒤
execute in minecraft:overworld run summon minecraft:item_display 120.5 195.5 5.5 {Tags:["rlk_dth","rlk_dth_bg"],item:{id:"minecraft:black_concrete",count:1,components:{"minecraft:item_model":"rlk:fade/room"}},item_display:"none",brightness:{sky:0,block:0},view_range:4f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[12.98f,12.98f,8.98f],right_rotation:[0f,0f,0f,1f]}}
execute in minecraft:overworld run summon minecraft:text_display 120.5 198.8 9.92 {Tags:["rlk_dth","rlk_dth_ttl"],Rotation:[180f,0f],brightness:{sky:15,block:15},alignment:"center",background:0,shadow:1b,line_width:400,text:{text:"사망했습니다!",color:"#E0483C",bold:true},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[2.6f,2.6f,2.6f]}}
execute in minecraft:overworld run summon minecraft:text_display 121.8 194.21 9.92 {Tags:["rlk_dth","rlk_dth_btn","rlk_dth_b1"],Rotation:[180f,0f],brightness:{sky:15,block:15},alignment:"center",background:-1608507352,line_width:400,text:{text:"   각성   ",color:"#8FC1FF"},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.6f,1.6f,1.6f]}}
execute in minecraft:overworld run summon minecraft:text_display 119.2 194.21 9.92 {Tags:["rlk_dth","rlk_dth_btn","rlk_dth_b2"],Rotation:[180f,0f],brightness:{sky:15,block:15},alignment:"center",background:-1608507352,line_width:400,text:{text:" 돌아가기 ",color:"#F0F0F0"},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.6f,1.6f,1.6f]}}
execute in minecraft:overworld run summon minecraft:marker 121.25 194.41 9.92 {Tags:["rlk_dth","rlk_dth_k1"]}
execute in minecraft:overworld run summon minecraft:marker 121.8 194.41 9.92 {Tags:["rlk_dth","rlk_dth_k1"]}
execute in minecraft:overworld run summon minecraft:marker 122.35 194.41 9.92 {Tags:["rlk_dth","rlk_dth_k1"]}
execute in minecraft:overworld run summon minecraft:marker 118.65 194.41 9.92 {Tags:["rlk_dth","rlk_dth_k2"]}
execute in minecraft:overworld run summon minecraft:marker 119.2 194.41 9.92 {Tags:["rlk_dth","rlk_dth_k2"]}
execute in minecraft:overworld run summon minecraft:marker 119.75 194.41 9.92 {Tags:["rlk_dth","rlk_dth_k2"]}
execute if entity @s[tag=rlk_body] in minecraft:overworld run summon minecraft:interaction 120.5 194.6 6.0 {Tags:["rlk_dth","rlk_dth_int"],width:3f,height:4f,response:0b}
scoreboard players set #dthHov tmp 0
