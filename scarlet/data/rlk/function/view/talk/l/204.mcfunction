# 대사 204 (플레이어, 114틱 동안): 「미래를 걱정할 필요는 없어. 혼자 나아갈 필요도 없고.」 # (tools/build_dialogue.py 가 만든다)
function rlk:view/talk/on
data modify storage rlk:talk d.extra[3].text set from storage rlk:talk who.me
data modify storage rlk:talk d.extra[4].text set from storage rlk:talk who.me
data modify storage rlk:talk d.extra[2].text set from storage rlk:talk em.me
data modify storage rlk:talk d.extra[16].text set value ""
data modify storage rlk:talk d.extra[17].text set value ""
scoreboard players set #tkT sk 0
scoreboard players set #tkE sk 114
function rlk:view/talk/p/86
