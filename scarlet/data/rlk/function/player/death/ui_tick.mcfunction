# 포인터와 버튼 (@s = 플레이어; 사망 공간에서 #dthBtn 틱부터 매 틱, player/death/ptr 다음). #ptOn tmp = 포인터의 끝이 「돌아가기」의 판 위에 있다
# 판의 자리(포인터와 같은 단위): 보통 크기, 켜져서 커진 크기(ui_draw · hl_on 의 자리와 크기에서 셈한다: 벽까지 6.42칸)
scoreboard players set #ptOn tmp 0
execute if score #dthHov tmp matches 0 if score #ptX tmp matches -1038..1090 if score #ptY tmp matches 2609..3128 run scoreboard players set #ptOn tmp 1
execute if score #dthHov tmp matches 1 if score #ptX tmp matches -1201..1261 if score #ptY tmp matches 2528..3128 run scoreboard players set #ptOn tmp 1
execute unless score #ptOn tmp = #dthHov tmp run function rlk:player/death/hover
# 누른 순간의 시선은 클릭보다 늦게 온다(한 틱, 화면이 느리면 몇 틱): 조금 전(#dthCk)의 클릭도 지금 버튼 위면 누른 것이다
execute if score #dthCk tmp matches 1.. if score #dthHov tmp matches 1 run return run function rlk:player/death/back
execute if score #dthCk tmp matches 1.. run scoreboard players remove #dthCk tmp 1
