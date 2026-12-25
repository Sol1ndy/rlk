# 놓았다 (settings/room/hold): 도는 빠르기는 그대로 두고(settings/room/coast 가 멈춘다) 네 틱 동안은 이어 잡을 수 있다
scoreboard players set #wdG tmp 2
# 화면이 느리면 클릭이 그 시선보다 먼저 온다: 스킨에서 단추로 빠르게 옮겨 누른 것이 스킨을 잡은 것으로 보인다. 짧게 누르고 그 사이에 거의 움직이지 않았으면
# 지금 포인터가 있는 것을 누른 것이다(settings/room/press 가 이 틱에 본다)
execute if score #wdLen tmp matches ..8 if score #wdMv tmp matches ..150 run scoreboard players set #wdCk tmp 1
execute if score #wdCk tmp matches 1 run scoreboard players set #wdG tmp 0
