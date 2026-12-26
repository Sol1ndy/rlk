# 대사 1 (intro 460틱, 56틱 동안): 「꽃 속에 술 한 병 놓고,」 # (tools/build_dialogue.py 가 만든다)
function rlk:view/talk/on
data modify storage rlk:talk d.extra[3].text set from storage rlk:talk who.hr
data modify storage rlk:talk d.extra[4].text set from storage rlk:talk who.hr
data modify storage rlk:talk d.extra[2].text set from storage rlk:talk em.hr
data modify storage rlk:talk d.extra[16].text set value ""
data modify storage rlk:talk d.extra[17].text set value ""
scoreboard players set #tkT sk 0
scoreboard players set #tkE sk 56
function rlk:view/talk/p/1
