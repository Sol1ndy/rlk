# 대사 117 (플레이어, 80틱 동안): 「... 떨어져? 우연이네, 그런데...」 # (tools/build_dialogue.py 가 만든다)
function rlk:view/talk/on
data modify storage rlk:talk d.extra[3].text set from storage rlk:talk who.me
data modify storage rlk:talk d.extra[4].text set from storage rlk:talk who.me
data modify storage rlk:talk d.extra[2].text set from storage rlk:talk em.me
data modify storage rlk:talk d.extra[16].text set value ""
data modify storage rlk:talk d.extra[17].text set value ""
scoreboard players set #tkT sk 0
scoreboard players set #tkE sk 80
function rlk:view/talk/p/38
