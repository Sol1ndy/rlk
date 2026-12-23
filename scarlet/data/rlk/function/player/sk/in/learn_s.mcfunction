# Shift 의 칸(2번)을 보았다 (player/sk/in/num_2). 세 번 보았는데 우클릭과 숫자의 모양은 아직 모르면 (나)로 본다: 왼쪽 Shift 를 「단축 바 슬롯 2」로 지정하는 것은 (나)뿐이다.
# 그래야 숫자 1 · 2(9 · 8번 칸)를 Shift 보다 먼저 누른 첫 버스트 스킬도 나간다
execute if score #layS sk matches ..2 run scoreboard players add #layS sk 1
execute if score #layS sk matches 3 if score #lay sk matches -1..1 run scoreboard players set #lay sk 2
