# 글 없이 스페이스 키의 그림만(누를 때까지). 없앨 때: view/talk/end(흐려짐) 또는 view/talk/off(바로)
scoreboard players set #tkA sk 0
function rlk:view/talk/on
data remove storage rlk:talk l
data modify storage rlk:talk d.extra[0].text set value ""
data modify storage rlk:talk d.extra[1].text set value ""
data modify storage rlk:talk d.extra[2].text set value ""
data modify storage rlk:talk d.extra[3].text set value ""
data modify storage rlk:talk d.extra[4].text set value ""
data modify storage rlk:talk d.extra[16].text set value ""
data modify storage rlk:talk d.extra[17].text set value ""
scoreboard players set #tkK sk 1
scoreboard players set #tkT sk 0
scoreboard players set #tkE sk 1000000
scoreboard players set #tkN sk -1
