# 대사 153 (라이덴 쇼군, 181틱 동안): 「당연히 에이가 앞으로 나아갈 때 끊임없이 무언가를 잃은 고통, 그리고 영원함에 도달하고자 하는 결심도 이어받았지.」 # (tools/build_dialogue.py 가 만든다)
function rlk:view/talk/on
data modify storage rlk:talk d.extra[3].text set from storage rlk:talk who.sg
data modify storage rlk:talk d.extra[4].text set from storage rlk:talk who.sg
data modify storage rlk:talk d.extra[2].text set from storage rlk:talk em.sg
data modify storage rlk:talk d.extra[16].text set value ""
data modify storage rlk:talk d.extra[17].text set value ""
scoreboard players set #tkT sk 0
scoreboard players set #tkE sk 181
function rlk:view/talk/p/60
