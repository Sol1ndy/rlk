# 대사 154 (라이덴 쇼군, 131틱 동안): 「결심, 용기, 사랑, 원한... 전부 시간의 흐름 속에서 변질하고 왜곡되지.」 # (tools/build_dialogue.py 가 만든다)
function rlk:view/talk/on
data modify storage rlk:talk d.extra[3].text set from storage rlk:talk who.sg
data modify storage rlk:talk d.extra[4].text set from storage rlk:talk who.sg
data modify storage rlk:talk d.extra[2].text set from storage rlk:talk em.sg
data modify storage rlk:talk d.extra[16].text set value ""
data modify storage rlk:talk d.extra[17].text set value ""
scoreboard players set #tkT sk 0
scoreboard players set #tkE sk 131
function rlk:view/talk/p/62
