# 맞바꾸기 없이 점프 입력만 왔다 (player/key/jump): 점프 = SPACE. 세 번 이어서 점프 = F 였으면 한 번은 넘어간다(맞바꾸기 둘이 밀린 한 틱에 와서 서로 되돌린 F): 이어서 또 오면 바꾼다
# F 에 달리기가 걸린 설정에서도 점프는 SPACE 다: 그대로 둔다
execute if score #kyL opt matches 2 run return 0
execute if score #kyL opt matches 1 if score #kyC opt matches 3.. run return run scoreboard players set #kyC opt 2
scoreboard players set #kyL opt 0
scoreboard players set #kyC opt 0
