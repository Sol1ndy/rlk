# F 에 달리기가 걸린 것을 보았다 (player/key/none): 점프 = SPACE, 버스트 키 = 웅크리기. 세 번 이어서 점프 = F 였으면 한 번은 넘어간다(짧은 F 와 SPACE 를 한꺼번에 누른 것일 수 있다)
execute if score #kyL opt matches 1 if score #kyC opt matches 3.. run return run scoreboard players set #kyC opt 2
execute unless score #kyL opt matches 0..1 run scoreboard players set #kyC opt 3
execute if score #kyL opt matches 0..1 run scoreboard players set #kyC opt 1
scoreboard players set #kyL opt 2
scoreboard players set #kyM opt 0
execute unless score #kyP opt matches 1 run scoreboard players set #kyQ opt 1
scoreboard players set #kyP opt 1
scoreboard players set #kQ view 0
