# 대사 211 (홍련, 117틱 동안): 「쇼군이여, 우리가 여기서 나갈 수 있게 도움을 주지 않겠나?」 # (tools/build_dialogue.py 가 만든다)
function rlk:view/talk/on
data modify storage rlk:talk d.extra[3].text set from storage rlk:talk who.hr
data modify storage rlk:talk d.extra[4].text set from storage rlk:talk who.hr
data modify storage rlk:talk d.extra[2].text set from storage rlk:talk em.hr
data modify storage rlk:talk d.extra[16].text set value ""
data modify storage rlk:talk d.extra[17].text set value ""
scoreboard players set #tkT sk 0
scoreboard players set #tkE sk 117
function rlk:view/talk/p/93
