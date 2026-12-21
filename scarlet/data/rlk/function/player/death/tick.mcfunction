# 사망 연출 매 틱 (@s = 플레이어, at @s; rlk:tick 이 player/tick 다음에, #dthOn tmp 가 1 이상일 때만)
# 연출 중이 아닌 플레이어: 남은 표시를 끈다(/reload 뒤 #dthOn 2 가 남았을 때; 'player' 태그는 한 명뿐)
execute unless score @s dthP matches 1.. run return run scoreboard players set #dthOn tmp 0
# 밖에서 되살림(rlk:fix · player/init 가 dead 를 0 으로): 연출을 접고, 사망 공간에 있었으면 죽은 자리로 돌려보낸다
execute unless score @s dead matches 1 run return run function rlk:player/death/leave
# /reload(load 가 #dthOn 을 2 로) · 다시 접속(rlkLeave: player/join/tick 이 이 틱의 끝에 지운다): 이어 가지 않고 '돌아가기'의 결과로 바로 마무리
execute if score #dthOn tmp matches 2.. run return run function rlk:player/death/finish
execute if score @s rlkLeave matches 1.. run return run function rlk:player/death/finish
execute if score @s dthP matches 1 run return run function rlk:player/death/p1
execute if score @s dthP matches 2 run return run function rlk:player/death/p2
function rlk:player/death/p3
