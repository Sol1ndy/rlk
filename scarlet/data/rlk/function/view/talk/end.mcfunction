# 떠 있는 줄을 지금부터 흐려지게 한다(키를 누른 뒤 등)
execute if score #tkA sk matches 1 if score #tkE sk > #tkT sk run scoreboard players operation #tkE sk = #tkT sk
