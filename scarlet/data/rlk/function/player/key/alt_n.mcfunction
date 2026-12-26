# 버스트 키 = 「웅크리기」인 것을 보았다 (player/key/ask_slot · ask_same). #kyQ opt 얼마나 확실한가: 1 처음 본 것 · 4 이어서 또 맞은 것. 셋부터는 어긋난 것 하나로는 바뀌지 않는다
execute if score #kyP opt matches 0 if score #kyQ opt matches 3.. run return run scoreboard players set #kyQ opt 2
execute if score #kyP opt matches 1 run return run scoreboard players set #kyQ opt 4
scoreboard players set #kyP opt 1
scoreboard players set #kyQ opt 1
