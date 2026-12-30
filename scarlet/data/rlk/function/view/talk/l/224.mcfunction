# 대사 224 (플레이어, 71틱 동안): 「친구에 대한 호의로 생각해 줘.」 # (tools/build_dialogue.py 가 만든다)
function rlk:view/talk/on
data modify storage rlk:talk d.extra[3].text set from storage rlk:talk who.me
data modify storage rlk:talk d.extra[4].text set from storage rlk:talk who.me
data modify storage rlk:talk d.extra[2].text set from storage rlk:talk em.me
data modify storage rlk:talk d.extra[16].text set value ""
data modify storage rlk:talk d.extra[17].text set value ""
scoreboard players set #tkT sk 0
scoreboard players set #tkE sk 71
function rlk:view/talk/p/99
