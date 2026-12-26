# 점프 = F 인 것을 보았다 (player/key/jump). #kyC opt 이어서 본 횟수(3까지; 셋이면 어긋난 것 하나로는 바뀌지 않는다: two). 아직 모르던 때에 처음 본 것은 바로 셋으로 친다: 예전 설정이면 거의 언제나 SPACE 가 먼저 와서 알려 준다
execute unless score #kyL opt matches 0..1 run scoreboard players set #kyC opt 3
scoreboard players set #kyL opt 1
scoreboard players set #kyM opt 0
execute unless score #kyC opt matches 3.. run scoreboard players add #kyC opt 1
