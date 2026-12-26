# 웅크리기 입력이 눌려 있다 (player/key/space): 버스트 키(#kyP 1)이거나 SPACE 다. 모르는 동안에는 가려질 때까지 기다린다(#kQ; 가릴 수 없었으면 SPACE 로 본다)
# 닷지 키와 함께 온 것(#kNd 1)은 어느 쪽도 아니다. 버스트 키와 닷지 키를 어쩌다 한꺼번에 누른 것은 버스트 키다(이어서 두 번이면 왼쪽 Shift 에 둘 다 걸려 있는 것: #kyD 2)
execute if score #kyP opt matches 1 if score #kNd view matches 1 if score #kyD opt matches 2.. run return 0
execute if score #kyP opt matches 1 run return run scoreboard players set #kB view 1
execute if score #kNd view matches 1 run return 0
execute unless score #kyP opt matches 0 if score #kQ view matches 1.. run return 0
scoreboard players set #kS view 1
