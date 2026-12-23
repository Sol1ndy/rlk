# 오버 드라이브의 줄의 걸음: 올림(남은 틱 #od × 40 / 전체 #odL) → #ob sk 1 ~ 40
scoreboard players operation #ob sk = #od sk
scoreboard players operation #ob sk *= #40 sk
scoreboard players operation #ob sk += #odL sk
scoreboard players remove #ob sk 1
scoreboard players operation #ob sk /= #odL sk
execute if score #ob sk matches 41.. run scoreboard players set #ob sk 40
