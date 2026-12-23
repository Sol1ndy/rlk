# 발동 섬광의 단계: 남은 틱 #flT 6..5 = 0, 4..3 = 1, 2..1 = 2 → #fl = 스킬의 자리 × 10 + 단계 (버스트 스킬은 + 100)
scoreboard players operation #fl sk = #flN sk
scoreboard players operation #fl sk *= #10 tmp
execute if score #flT sk matches 3..4 run scoreboard players add #fl sk 1
execute if score #flT sk matches ..2 run scoreboard players add #fl sk 2
execute if score #flB sk matches 1 run scoreboard players add #fl sk 100
