# Shift 를 누른 지 네 틱 동안 칸이 그대로다 (player/sk/input). 왼쪽 Shift 를 「단축 바 슬롯 2」로도 지정했으면(#layS 2 이상) 숫자를 같은 순간에 누른 것이다: 번호가 큰 숫자의 칸이
# 남았는데 그 칸은 앞에서도 골라져 있었다. 지정하지 않은 것이면 2번 칸이 아닌 데서 그대로인 것이 보통이다(#layS 를 줄인다; 잘못 알았어도 곧 그치게 2 씩, 스킬이 나간 것은 1 만:
# 같은 버스트를 같은 순간에 잇달아 두 번 눌러도 둘 다 나간다)
execute if score #ix sk matches 2 run return 0
execute if score #layS sk matches 2.. if score #md sk matches 2 run function rlk:player/sk/in/same
execute if score #layS sk matches 2.. if score #qb sk matches 1.. run return run scoreboard players remove #layS sk 1
execute if score #layS sk matches 2.. run return run scoreboard players remove #layS sk 2
execute if score #layS sk matches -2.. run scoreboard players remove #layS sk 1
