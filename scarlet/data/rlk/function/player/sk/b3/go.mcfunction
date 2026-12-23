# 오버 드라이브 (@s = 플레이어; player/sk/begin): 빠르게 한 바퀴 돌며 베고(타격 4틱) 칼에 힘을 두른다. 누른 틱부터 근접 공격력과 평타의 속도가 오른다(player/sk/od/*)
scoreboard players set #clip sk 29
scoreboard players set #out sk 21
scoreboard players set #saE sk 21
scoreboard players set @s vAimT 4
function rlk:char/motion/go/bu3
function rlk:player/sk/od/on
