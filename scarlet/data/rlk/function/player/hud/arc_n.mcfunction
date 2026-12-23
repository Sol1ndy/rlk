# 유예 고리의 조각 수: 올림(남은 틱 #gr × 8 / 처음 길이 #grM) → #ar = 스킬 × 10 + 조각
scoreboard players operation #ar sk = #gr sk
scoreboard players operation #ar sk *= #8 sk
scoreboard players operation #ar sk += #grM sk
scoreboard players remove #ar sk 1
scoreboard players operation #ar sk /= #grM sk
execute if score #ar sk matches 9.. run scoreboard players set #ar sk 8
scoreboard players operation #n sk = #n0 sk
scoreboard players operation #n sk *= #10 tmp
scoreboard players operation #ar sk += #n sk
