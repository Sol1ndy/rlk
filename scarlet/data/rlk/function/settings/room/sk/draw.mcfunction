# 스킬 설명의 방에 놓이는 것 (@s = 플레이어; settings/room/ui_draw). 벽은 스킨 방의 안감 그대로(빛의 수 12 6: 글 없이 벽만), 글과 표지는 눈 앞 3칸의 판 한 장(11 6: 늘 아바타와 이펙트의 앞),
# 바닥의 그림자 한 장(10 6). 모두 리소스팩의 셰이더가 그린다(rlk show.glsl, tools/build_skill_room.py). 판의 상태는 settings/room/sk/say
kill @e[tag=rlk_wd]
kill @e[tag=rlk_ptr]
execute in minecraft:overworld run summon minecraft:item_display 120.5 195.5 5.5 {Tags:["rlk_wd","rlk_wd_ln"],item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:skin/room"}},item_display:"none",brightness:{sky:12,block:6},view_range:4f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[12.98f,12.98f,8.98f],right_rotation:[0f,0f,0f,1f]}}
execute in minecraft:overworld run summon minecraft:item_display 120.5 196.62 6.5 {Tags:["rlk_wd","rlk_wd_bg"],item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:skill/signs"}},item_display:"none",brightness:{sky:11,block:6},view_range:4f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[13f,13f,1f],right_rotation:[0f,0f,0f,1f]}}
execute in minecraft:overworld run summon minecraft:item_display 121.5 196.0 14.6 {Tags:["rlk_wd","rlk_wd_sh"],teleport_duration:3,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:skill/shadow"}},item_display:"none",brightness:{sky:10,block:6},view_range:4f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[2.6f,1f,2.6f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players set #wdSl tmp 0
scoreboard players set #wdG tmp 0
scoreboard players set #wdSayW tmp -1
# 포인터(player/death/ui_draw 와 같은 것)
data remove storage rlk:ptr was
execute in minecraft:overworld run summon minecraft:text_display 120.5 196.62 9.7 {Tags:["rlk_dth","rlk_ptr"],Rotation:[180f,0f],see_through:1b,background:0,text_opacity:-126b,text:{text:"\ue111",font:"rlk:death",color:"#F9FFFF",shadow_color:0}}
# 누르기: 눈을 감싼 인터랙션(settings/room/sk/click)
execute in minecraft:overworld run summon minecraft:interaction 120.5 194.6 3.5 {Tags:["rlk_wd","rlk_wd_int"],width:3f,height:4f,response:0b}
