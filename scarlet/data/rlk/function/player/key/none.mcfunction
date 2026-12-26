# 앞 틱의 맞바꾸기에 F 의 이동 입력이 오지 않았다 (@s = 플레이어; player/key/run)
# 맞바꾸기와 같은 틱에(#kPt 1) 또는 이 틱에 달리기 입력이 눌렸으면 F 에 달리기가 걸린 것이다
execute unless score #kyL opt matches 2 if score #kP view matches 1 if score #kPp view matches 0 run return run function rlk:player/key/with_p
execute unless score #kyL opt matches 2 if score #kPt view matches ..1 run return run function rlk:player/key/with_p
# 하나로는 아주 짧게 누른 F(클라이언트의 한 틱 안에 뗌)일 수 있고, 셋이 이어지면 F 에 이동 입력이 걸려 있지 않은 것이다
execute if score #kyL opt matches 0 run return 0
scoreboard players add #kyM opt 1
execute if score #kyM opt matches ..2 run return 0
scoreboard players set #kyL opt 0
scoreboard players set #kyC opt 0
scoreboard players set #kyM opt 0
