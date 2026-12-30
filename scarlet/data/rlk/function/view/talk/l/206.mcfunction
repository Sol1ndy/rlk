# 대사 206 (플레이어, 102틱 동안): 「하지만 검을 뽑는 이유가 힘의 격과 한계를 결정지었어.」 # (tools/build_dialogue.py 가 만든다)
function rlk:view/talk/on
data modify storage rlk:talk d.extra[3].text set from storage rlk:talk who.me
data modify storage rlk:talk d.extra[4].text set from storage rlk:talk who.me
data modify storage rlk:talk d.extra[2].text set from storage rlk:talk em.me
data modify storage rlk:talk d.extra[16].text set value ""
data modify storage rlk:talk d.extra[17].text set value ""
scoreboard players set #tkT sk 0
scoreboard players set #tkE sk 102
function rlk:view/talk/p/88
