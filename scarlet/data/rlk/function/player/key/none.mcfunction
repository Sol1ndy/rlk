# 앞 틱의 맞바꾸기에 점프 입력이 오지 않았다 (player/key/run): 하나로는 아주 짧게 누른 F(클라이언트의 한 틱 안에 뗌)일 수 있고, 셋이 이어지면 F 에 점프가 걸려 있지 않은 것이다
execute if score #kyL opt matches 0 run return 0
scoreboard players add #kyM opt 1
execute if score #kyM opt matches ..2 run return 0
scoreboard players set #kyL opt 0
scoreboard players set #kyC opt 0
scoreboard players set #kyM opt 0
