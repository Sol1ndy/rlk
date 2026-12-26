# 자동 생성(tools/build_bossbar.py): 고치지 말고 생성기를 고칠 것
# 게이지의 줄 수: #buSub / #buSubMax 의 올림
execute if score #buSub bu matches ..-1 run scoreboard players set #buSub bu 0
execute if score #buSubCol bu matches 2 run return run function rlk:bossui/drum_n
scoreboard players operation #s bu = #buSub bu
scoreboard players operation #s bu *= #65 bu
scoreboard players operation #s bu += #buSubMax bu
scoreboard players remove #s bu 1
scoreboard players operation #s bu /= #buSubMax bu
execute if score #s bu matches 66.. run scoreboard players set #s bu 65
