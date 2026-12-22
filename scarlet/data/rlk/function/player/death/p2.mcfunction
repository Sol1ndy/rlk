# 2단계: 사망 공간 (@s = 플레이어, at @s; 매 틱). 런 · 테스트는 '돌아가기'까지 그대로 둔다
# 자리를 벗어남(밖에서 옮김: rlk:reset · 흐름 레인의 이동 …): '돌아가기'의 결과로 마무리
execute in minecraft:overworld positioned 120.5 195 3.5 unless entity @s[distance=..2.5] run return run function rlk:player/death/finish
# 움직이지 못하게 받침에 붙들어 둔다
function rlk:player/death/seat
# 화면: #dthLift 틱에 검은 화면이 걷히기 시작, 다 걷힐 때(#dthLiftE)까지 제목 줄은 연출의 것 — 그 뒤 조준점이 돌아온다(F5: player/death/view)
execute if score @s dthT < #dthLiftE tmp run scoreboard players set @s vBig 3
execute if score @s dthT = #dthLift tmp run function rlk:player/death/fade_lift
# 액션바의 체력 줄은 쉰다(player/hud/tick 의 hudHold)
execute unless score @s hudHold matches 2.. run scoreboard players set @s hudHold 2
# 글 · 버튼이 없어졌으면(밖에서 지움) 다시 그린다: 버튼 없는 검은 방에 남지 않는다
execute unless entity @e[type=minecraft:text_display,tag=rlk_dth_b2,limit=1] run function rlk:player/death/ui_draw
# 버튼은 #dthBtn 틱부터 반응(전투 중에 누르던 클릭이 버튼을 누르지 않게)
execute if score #dthCd tmp matches 1.. run scoreboard players remove #dthCd tmp 1
execute if score @s dthT >= #dthBtn tmp run function rlk:player/death/ui_tick
execute if score @s dthT matches ..99999 run scoreboard players add @s dthT 1
