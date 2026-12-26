# 달리기 입력이 눌려 있다 (player/key/space; F 에 걸린 것이 아니다): 버스트 키이거나(#kyP 0), 점프가 SPACE 가 아니면 SPACE 다(1). 모르는 동안에는 가려질 때까지 기다린다(가릴 수 없었으면 버스트 키로 본다)
execute if score #kyP opt matches 1 unless score #kyL opt matches 0 run return run scoreboard players set #kS view 1
execute if score #kyP opt matches 1 run return 0
execute unless score #kyP opt matches 0 if score #kQ view matches 1.. run return 0
# F 의 것인지도 다음 틱에 안다(none)
execute unless score #kyP opt matches 0 if score #kPt view matches ..1 run return 0
scoreboard players set #kB view 1
