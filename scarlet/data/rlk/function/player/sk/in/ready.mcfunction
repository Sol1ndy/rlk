# 준비 자세 (@s = 플레이어; player/sk/input, 숫자 없이 우클릭을 누른 뒤): 숫자가 오면 그 스킬(player/sk/in/ask 가 이미 받음). 우클릭을 뗐거나 #inWt 틱을
# 누르고 있었으면 고른 칸의 스킬 — 서버는 이미 고른 칸의 숫자를 다시 누른 것을 모르므로, 같은 스킬은 이렇게 나간다
# 다른 행동(공격 · 닷지 · 패링)이 자세를 가져갔으면 끝
execute if entity @e[tag=rlk_av,limit=1] unless score @s pmClip matches 14 run return run scoreboard players set #rdy sk 0
scoreboard players add #rdy sk 1
execute if score #rcG sk matches 2.. if score #rdy sk < #inWt sk run return 0
scoreboard players set #rdy sk 0
# 스킬이 없는 칸(5 ~ 9번): 자세만 풀린다
execute if score #slot sk matches 0 run return run execute if score @s pmClip matches 14 run function rlk:char/motion/finish
scoreboard players operation #rq sk = #slot sk
scoreboard players operation #rqT sk = #inBf sk
scoreboard players set #imp sk 1
