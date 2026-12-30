# 대사 152 (라이덴 쇼군, 186틱 동안): 「이 몸은 드높은 위엄을 상징하고, 나라를 다스리는 권력을 부여받았으며, 「라이덴 쇼군」 의 모든 것이 응축된 몸이다.」 # (tools/build_dialogue.py 가 만든다)
function rlk:view/talk/on
data modify storage rlk:talk d.extra[3].text set from storage rlk:talk who.sg
data modify storage rlk:talk d.extra[4].text set from storage rlk:talk who.sg
data modify storage rlk:talk d.extra[2].text set from storage rlk:talk em.sg
data modify storage rlk:talk d.extra[16].text set value ""
data modify storage rlk:talk d.extra[17].text set value ""
scoreboard players set #tkT sk 0
scoreboard players set #tkE sk 186
function rlk:view/talk/p/58
