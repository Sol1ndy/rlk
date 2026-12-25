# 자동 생성(tools/build_bossbar.py): 고치지 말고 생성기를 고칠 것
# 붉은 네모의 끝(#t)이 바뀜. 흰 네모 아래에 깔려 있으므로 흰 것보다 많을 때만 있다
scoreboard players operation #hT bu = #t bu
execute if score #t bu <= #n bu run return run data modify storage rlk:bu line[0].extra[3].text set value ""
execute store result storage rlk:bu a.n int 1 run scoreboard players get #t bu
function rlk:bossui/lost_set with storage rlk:bu a
