# 버스트 스킬 판 (#pn sk 1000 + 100 = 3칸 · 200 = 4칸 이상 참): 1 · 2 · 3 은 세 칸, 4 는 네 칸이 차면 밝다. 그림은 영상처럼 희고, 테와 소모량이 붉다
data modify storage rlk:hud v.extra[12].color set value "#FDC801"
data modify storage rlk:hud v.extra[21].color set value "#FDFF01"
data modify storage rlk:hud v.extra[21].text set from storage rlk:hud def.cost.bu
data modify storage rlk:hud v.extra[22].text set from storage rlk:hud def.key.bu
data modify storage rlk:hud v.extra[13] set value {text:"",color:"#FD6E00"}
data modify storage rlk:hud v.extra[14] set value {text:"",color:"#FD6E00"}
data modify storage rlk:hud v.extra[15] set value {text:"",color:"#FD6E00"}
data modify storage rlk:hud v.extra[16] set value {text:"",color:"#FD6E00"}
data modify storage rlk:hud v.extra[13].text set from storage rlk:hud def.sk.bu[0]
data modify storage rlk:hud v.extra[14].text set from storage rlk:hud def.sk.bu[1]
data modify storage rlk:hud v.extra[15].text set from storage rlk:hud def.sk.bu[2]
data modify storage rlk:hud v.extra[16].text set from storage rlk:hud def.sk.bu[3]
execute if score #pn sk matches 1100.. run data modify storage rlk:hud v.extra[13].color set value "#FDFF00"
execute if score #pn sk matches 1100.. run data modify storage rlk:hud v.extra[14].color set value "#FDFF00"
execute if score #pn sk matches 1100.. run data modify storage rlk:hud v.extra[15].color set value "#FDFF00"
execute if score #pn sk matches 1200.. run data modify storage rlk:hud v.extra[16].color set value "#FDFF00"
