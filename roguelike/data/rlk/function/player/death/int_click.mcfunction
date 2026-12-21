# @s = 사망 공간의 인터랙션(개발자 모드): 좌클릭이 남아 있음 → 플레이어의 클릭으로
data remove entity @s attack
execute as @a[tag=player,scores={dthP=2},limit=1] run function rlk:player/death/click
