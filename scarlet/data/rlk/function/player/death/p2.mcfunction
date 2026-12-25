# 2단계: 사망 공간 (@s = 플레이어, at @s; 매 틱). 런 · 테스트는 '돌아가기'까지 그대로 둔다
# 자리를 벗어남(밖에서 옮김: 시험 명령 · /tp …): '돌아가기'의 결과로 마무리
execute in minecraft:overworld positioned 120.5 195 3.5 unless entity @s[distance=..2.5] run return run function rlk:player/death/finish
# 움직이지 못하게 받침에 붙들어 둔다
function rlk:player/death/seat
# 화면: #dthLift 틱에 검은 화면이 걷히기 시작, 다 걷힐 때(#dthLiftE)까지 제목 줄은 연출의 것
execute if score @s dthT < #dthLiftE tmp run scoreboard players set @s vBig 3
execute if score @s dthT = #dthLift tmp run function rlk:player/death/fade_lift
# 액션바의 체력 줄은 쉰다(player/hud/tick 의 hudHold)
execute unless score @s hudHold matches 2.. run scoreboard players set @s hudHold 2
# 글 · 버튼이 없어졌으면(밖에서 지움) 다시 그린다: 버튼 없는 검은 방에 남지 않는다
execute unless entity @e[type=minecraft:text_display,tag=rlk_dth_b2,limit=1] run function rlk:player/death/ui_draw
execute unless entity @e[type=minecraft:text_display,tag=rlk_ptr,limit=1] run function rlk:player/death/ui_draw
# 화면이 걷히기 시작하는 틱에 포인터가 한가운데에 나온다. 그 뒤로는 시선이 움직이는 만큼 움직인다
execute if score @s dthT >= #dthLift tmp run function rlk:player/ptr/tick
# 눈을 감싼 인터랙션에 남은 좌클릭(버튼이 아직 반응하지 않는 동안의 것은 player/death/click 이 버린다)
execute as @e[type=minecraft:interaction,tag=rlk_dth_int,limit=1] if data entity @s attack run function rlk:player/death/int_click
# 버튼은 #dthBtn 틱(다 걷힌 틱)부터 반응한다
execute if score @s dthP matches 2 if score @s dthT >= #dthBtn tmp run function rlk:player/death/ui_tick
# 포인터를 그 자리에, 버튼과 같은 틱에 켜지고 꺼지게
execute if score @s dthT >= #dthLift tmp run function rlk:player/ptr/show
execute if score @s dthP matches 2 if score @s dthT matches ..99999 run scoreboard players add @s dthT 1
