# 라이징 브레이크 (@s = 플레이어; player/sk/begin): 높이 뛰어올라 칼에 힘을 모으고 내려찍는다. 몸이 정말 뛴다(player/sk/b2/air). 땅에 닿는 틱이 34틱이다
scoreboard players set #clip sk 28
scoreboard players set #out sk 48
scoreboard players set #saE sk 48
scoreboard players set @s vAimT 34
scoreboard players set #fall sk 0
function rlk:char/motion/go/bu2
