# 대사 105 (???, 62틱 동안): 「예외는... 영원의 적.」 # (tools/build_dialogue.py 가 만든다)
function rlk:view/talk/on
data modify storage rlk:talk d.extra[3].text set from storage rlk:talk who.q
data modify storage rlk:talk d.extra[4].text set from storage rlk:talk who.q
data modify storage rlk:talk d.extra[2].text set from storage rlk:talk em.q
data modify storage rlk:talk d.extra[16].text set value ""
data modify storage rlk:talk d.extra[17].text set value ""
scoreboard players set #tkT sk 0
scoreboard players set #tkE sk 62
function rlk:view/talk/p/30
