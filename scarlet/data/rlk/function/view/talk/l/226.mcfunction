# 대사 226 (홍련, 114틱 동안): 「낭자가 '친구에 대한 호의'라고 했으니 기쁘게 받는 걸로 함세.」 # (tools/build_dialogue.py 가 만든다)
function rlk:view/talk/on
data modify storage rlk:talk d.extra[3].text set from storage rlk:talk who.hr
data modify storage rlk:talk d.extra[4].text set from storage rlk:talk who.hr
data modify storage rlk:talk d.extra[2].text set from storage rlk:talk em.hr
data modify storage rlk:talk d.extra[16].text set value ""
data modify storage rlk:talk d.extra[17].text set value ""
scoreboard players set #tkT sk 0
scoreboard players set #tkE sk 114
function rlk:view/talk/p/101
