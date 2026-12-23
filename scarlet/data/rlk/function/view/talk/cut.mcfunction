# (매크로 a, b, c = 글자 수) 글을 넷으로 나눈다: 다 뜬 글자 · 2/3 · 1/3 · 아직(투명)
$data modify storage rlk:talk d.extra[11].text set string storage rlk:talk l.t 0 $(a)
$data modify storage rlk:talk d.extra[12].text set string storage rlk:talk l.t $(a) $(b)
$data modify storage rlk:talk d.extra[13].text set string storage rlk:talk l.t $(b) $(c)
$data modify storage rlk:talk d.extra[14].text set string storage rlk:talk l.t $(c)
data modify storage rlk:talk d.extra[6].text set from storage rlk:talk d.extra[11].text
data modify storage rlk:talk d.extra[7].text set from storage rlk:talk d.extra[12].text
data modify storage rlk:talk d.extra[8].text set from storage rlk:talk d.extra[13].text
data modify storage rlk:talk d.extra[9].text set from storage rlk:talk d.extra[14].text
