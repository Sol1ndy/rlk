# 막는 동안의 걸음 (@s = 플레이어; player/def/input 의 끝: F 를 받은 틱(player/def/press)부터 할 일이 남은 동안(#gdA view)). 사용자 12-27: 「f키 홀드 전으로 바꾸자. 꾹 눌러도 한 번만 작동되고 해제되도록. 근데 슬로우는 남겨」
# #gdV view = 걷는 속도의 %(view/move 가 곱한다). 막는 자세(클립 5)가 이동 키에 길을 내주는 틱(pmOut)까지 반으로 내려가고, 그때부터, 또는 다른 동작이 자세를 끊은 틱부터 세 틱에 제 속도로 돌아온다(화면이 덜컥하지 않게).
# F 가 아직 눌려 있는지는 보지 않는다: 다시 막으려면 새로 누른다
# 큰 검기에 눌리는 동안(#now 가 #rootT view 앞: 라이덴의 패턴 44가 틱마다 미룬다)은 4분의 1 속도다. 지나면 아래의 걸음으로 네 틱에 돌아온다
execute if score #now cb < #rootT view run return run scoreboard players set #gdV view 25
# #gdT = 이 틱에 보일 자세의 틱
scoreboard players operation #gdT view = @s pmTick
scoreboard players add #gdT view 1
scoreboard players set #gdO view 0
execute if score @s pmClip matches 5 if score #gdT view < @s pmOut run scoreboard players set #gdO view 1
execute if score #gdO view matches 1 run scoreboard players remove #gdV view 17
execute if score #gdO view matches 0 run scoreboard players add #gdV view 17
execute if score #gdV view matches ..49 run scoreboard players set #gdV view 50
# 제 속도로 돌아왔으면 끝
execute if score #gdV view matches 100.. run scoreboard players set #gdA view 0
execute if score #gdV view matches 101.. run scoreboard players set #gdV view 100
