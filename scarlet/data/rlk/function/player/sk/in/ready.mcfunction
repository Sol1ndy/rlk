# 준비 자세 (@s = 플레이어; player/sk/input): 우클릭을 누르고 있는 동안 9틱의 자세로 서서 숫자를 기다린다. 숫자가 오면 그 스킬(player/sk/in/ask 가 이미 받음). 떼면
# 클립의 나머지(10 ~ 14틱)가 선 자세로 되돌린다. 스스로 나가는 스킬은 없다
# 다른 행동(공격 · 닷지 · 패링)이 자세를 가져갔으면 끝
execute if entity @e[tag=rlk_av,limit=1] unless score @s pmClip matches 14 run return run scoreboard players set #rdy sk 0
execute unless score #rcG sk matches 2.. run return run scoreboard players set #rdy sk 0
execute if score @s pmTick matches 9.. run scoreboard players set @s pmTick 8
