# 떠 있는 대사를 바로 지운다(건너뛰기 · 정리 · 사망 · /reload · 제거). 없으면 아무 일도 없다
execute unless score #tkA sk matches 1 run return 0
scoreboard players set #tkA sk 0
data remove storage rlk:talk l
execute as @a[tag=player] run function rlk:view/talk/blank
