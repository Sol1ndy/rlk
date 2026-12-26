# 버스트 키 = 「달리기」인 것을 보았다 (player/key/ask_slot · ask_same). 달리기가 F 에 걸린 설정(#kyL 2)에서는 아니다. #kyQ opt 얼마나 확실한가(alt_n 과 같다)
execute if score #kyL opt matches 2 run return 0
execute if score #kyP opt matches 1 if score #kyQ opt matches 3.. run return run scoreboard players set #kyQ opt 2
execute if score #kyP opt matches 0 run return run scoreboard players set #kyQ opt 4
scoreboard players set #kyP opt 0
scoreboard players set #kyQ opt 1
