# 템페스트 (@s = 플레이어; player/sk/begin): 칼을 역수로 쥐고 자세를 잡았다가 사라져 일대를 수없이 벤다. 풀리는 틱까지 무적(#inv: player/def/judge · kd/force · mboss/pl_dot2)
scoreboard players set #clip sk 30
scoreboard players set #out sk 84
scoreboard players set #saE sk 0
scoreboard players set #sa sk 0
scoreboard players set #inv sk 1
scoreboard players set @s vAimT 27
function rlk:char/motion/go/bu4
# 회복의 나머지(player/sk/b4/heal)
scoreboard players set #hlR sk 0
