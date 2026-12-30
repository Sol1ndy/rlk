# 대사 222 (홍련, 71틱 동안): 「오해를 푼 것 같아 다행이구만.」 # (tools/build_dialogue.py 가 만든다)
function rlk:view/talk/on
data modify storage rlk:talk d.extra[3].text set from storage rlk:talk who.hr
data modify storage rlk:talk d.extra[4].text set from storage rlk:talk who.hr
data modify storage rlk:talk d.extra[2].text set from storage rlk:talk em.hr
data modify storage rlk:talk d.extra[16].text set value ""
data modify storage rlk:talk d.extra[17].text set value ""
scoreboard players set #tkT sk 0
scoreboard players set #tkE sk 71
function rlk:view/talk/p/97
