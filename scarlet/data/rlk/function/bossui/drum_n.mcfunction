# 자동 생성(tools/build_bossbar.py): 고치지 말고 생성기를 고칠 것
# 북 다섯에 남은 네모 수(0 .. 130, 올림: 다 찢어지기 전에는 하나가 남는다) + 66(글자열의 표에서 게이지 뒤)
scoreboard players operation #s bu = #buSub bu
scoreboard players operation #s bu *= #130 bu
scoreboard players operation #s bu += #buSubMax bu
scoreboard players remove #s bu 1
scoreboard players operation #s bu /= #buSubMax bu
execute if score #s bu matches 131.. run scoreboard players set #s bu 130
scoreboard players add #s bu 66
