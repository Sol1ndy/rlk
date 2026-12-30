# 대사 208 (라이덴 쇼군, 95틱 동안): 「너의 새로운 의지는 마모돼서 탄생한 것이 아니다.」 # (tools/build_dialogue.py 가 만든다)
function rlk:view/talk/on
data modify storage rlk:talk d.extra[3].text set from storage rlk:talk who.sg
data modify storage rlk:talk d.extra[4].text set from storage rlk:talk who.sg
data modify storage rlk:talk d.extra[2].text set from storage rlk:talk em.sg
data modify storage rlk:talk d.extra[16].text set value ""
data modify storage rlk:talk d.extra[17].text set value ""
scoreboard players set #tkT sk 0
scoreboard players set #tkE sk 95
function rlk:view/talk/p/90
