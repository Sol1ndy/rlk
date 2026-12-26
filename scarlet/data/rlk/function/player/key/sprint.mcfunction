# 달리기 입력이 막 눌렸다 (@s = 플레이어; player/key/run): SPACE 인가, 버스트 키인가, F 인가
scoreboard players set #kPt view 0
# 새로 누른 맞바꾸기와 함께 왔으면 F 의 것일 수 있다: 다음 틱에 점프 입력이 오는지 보고 안다(none). F 에 달리기가 걸린 것을 이미 알면(#kyL 2) 한 번 더 본 것이다
execute if score #kFt view matches ..1 if score #kWt view matches ..1 if score #kyL opt matches 2 unless score #kyC opt matches 3.. run scoreboard players add #kyC opt 1
execute if score #kFt view matches ..1 if score #kWt view matches ..1 run return 0
scoreboard players set #kT view 2
execute unless score #kyL opt matches 2 run return run function rlk:player/key/ask_on
# F 에 달리기가 걸려 있는데 맞바꾸기가 보이지 않았다: 그래도 새로 누른 F 다(서버가 밀려 둘이 한 틱에 오면 서로 되돌린다)
scoreboard players set #kRn view 0
scoreboard players set #kFn view 1
scoreboard players set #kFt view 0
