# 대사 131 (플레이어, 54틱 동안): 「괜찮아. 나한테 맡겨.」 # (tools/build_dialogue.py 가 만든다)
function rlk:view/talk/on
data modify storage rlk:talk d.extra[3].text set from storage rlk:talk who.me
data modify storage rlk:talk d.extra[4].text set from storage rlk:talk who.me
data modify storage rlk:talk d.extra[2].text set from storage rlk:talk em.me
data modify storage rlk:talk d.extra[16].text set value ""
data modify storage rlk:talk d.extra[17].text set value ""
scoreboard players set #tkT sk 0
scoreboard players set #tkE sk 54
function rlk:view/talk/p/52
