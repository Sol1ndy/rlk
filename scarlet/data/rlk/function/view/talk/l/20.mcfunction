# 대사 20 (ending 731틱, 118틱 동안): 「다음 번에 만나면, 그땐 같이 한잔 하면 좋을 텐데...」 # (tools/build_dialogue.py 가 만든다)
function rlk:view/talk/on
data modify storage rlk:talk d.extra[3].text set from storage rlk:talk who.hr
data modify storage rlk:talk d.extra[4].text set from storage rlk:talk who.hr
data modify storage rlk:talk d.extra[2].text set from storage rlk:talk em.hr
data modify storage rlk:talk d.extra[16].text set value ""
data modify storage rlk:talk d.extra[17].text set value ""
scoreboard players set #tkT sk 0
scoreboard players set #tkE sk 118
function rlk:view/talk/p/21
