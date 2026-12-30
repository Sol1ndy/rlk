# 대사 202 (라이덴 쇼군, 162틱 동안): 「네가 법칙을 뛰어넘지는 못할 거라고 생각했는데, 내가 너무 멋대로 네 영혼을 과소평가했군.」 # (tools/build_dialogue.py 가 만든다)
function rlk:view/talk/on
data modify storage rlk:talk d.extra[3].text set from storage rlk:talk who.sg
data modify storage rlk:talk d.extra[4].text set from storage rlk:talk who.sg
data modify storage rlk:talk d.extra[2].text set from storage rlk:talk em.sg
data modify storage rlk:talk d.extra[16].text set value ""
data modify storage rlk:talk d.extra[17].text set value ""
scoreboard players set #tkT sk 0
scoreboard players set #tkE sk 162
function rlk:view/talk/p/84
