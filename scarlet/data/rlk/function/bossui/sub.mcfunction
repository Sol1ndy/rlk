# 자동 생성(tools/build_bossbar.py): 고치지 말고 생성기를 고칠 것
# 게이지가 바뀜(#s, -1 = 없음). 북이 걸려 있는 동안에는 체력이 멎어 있으므로 그 네모가 잿빛이다
scoreboard players operation #hS bu = #s bu
execute if score #s bu matches ..65 run data modify storage rlk:bu line[0].extra[4].color set value "#F8FF00"
execute if score #s bu matches 66.. run data modify storage rlk:bu line[0].extra[4].color set value "#F8AA00"
execute if score #s bu matches -1 run data modify storage rlk:bu line[0].extra[5].text set value ""
execute if score #s bu matches -1 run return run data modify storage rlk:bu line[0].extra[6].text set value ""
data modify storage rlk:bu line[0].extra[5].text set from storage rlk:bu def.sub[65]
execute store result storage rlk:bu a.n int 1 run scoreboard players get #s bu
function rlk:bossui/sub_set with storage rlk:bu a
