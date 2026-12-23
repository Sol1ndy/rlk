# (가)에서 우클릭을 새로 눌렀는데 칸이 9번이 아니다 (player/sk/input): 우클릭과 바로 다음에 누른 숫자가 한 서버 틱에 겹쳐 왔고, 그 숫자는 앞에서도 골라져 있던 칸이다
scoreboard players add #lay sk 1
scoreboard players operation #new sk = #ix sk
