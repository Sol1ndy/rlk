# 자동 생성(tools/build_bossbar.py): 고치지 말고 생성기를 고칠 것
# 보스가 바뀜(#mbId mb = 등록부의 번호): 막대 위의 이름. 이름이 없는 보스는 빈 글
scoreboard players operation #hW bu = #mbId mb
data modify storage rlk:bu line[0].extra[1].text set value ""
execute if score #mbId mb matches 21 run data modify storage rlk:bu line[0].extra[1].text set value ""
execute if score #mbId mb matches 22 run data modify storage rlk:bu line[0].extra[1].text set value ""
