# 대사 111 (???, 92틱 동안): 「휴, 아찔했네... 낭자, 괜찮은가?」 # (tools/build_dialogue.py 가 만든다)
function rlk:view/talk/on
data modify storage rlk:talk d.extra[3].text set from storage rlk:talk who.q
data modify storage rlk:talk d.extra[4].text set from storage rlk:talk who.q
data modify storage rlk:talk d.extra[2].text set from storage rlk:talk em.q
data modify storage rlk:talk d.extra[16].text set value ""
data modify storage rlk:talk d.extra[17].text set value ""
scoreboard players set #tkT sk 0
scoreboard players set #tkE sk 92
function rlk:view/talk/p/32
