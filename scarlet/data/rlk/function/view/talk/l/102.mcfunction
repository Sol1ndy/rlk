# 대사 102 (???, 102틱 동안): 「특이한 일이군. 어떻게 들어온 거지?」 # (tools/build_dialogue.py 가 만든다)
function rlk:view/talk/on
data modify storage rlk:talk d.extra[3].text set from storage rlk:talk who.q
data modify storage rlk:talk d.extra[4].text set from storage rlk:talk who.q
data modify storage rlk:talk d.extra[2].text set from storage rlk:talk em.q
data modify storage rlk:talk d.extra[16].text set value ""
data modify storage rlk:talk d.extra[17].text set value ""
scoreboard players set #tkT sk 0
scoreboard players set #tkE sk 102
function rlk:view/talk/p/27
