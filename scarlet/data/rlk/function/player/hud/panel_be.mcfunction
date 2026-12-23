# 베타 스킬 판 (#pn sk < 1000): 100 자리 = 쓸 수 있음(베타 에너지가 소모량 이상), 1 자리 = 추가타를 받는 스킬(유예 중)
data modify storage rlk:hud v.extra[12].color set value "#FD7800"
data modify storage rlk:hud v.extra[21].color set value "#FDE102"
data modify storage rlk:hud v.extra[21].text set from storage rlk:hud def.cost.be
data modify storage rlk:hud v.extra[22].text set from storage rlk:hud def.key.be
data modify storage rlk:hud v.extra[13] set value {text:"",color:"#FD6E00"}
data modify storage rlk:hud v.extra[14] set value {text:"",color:"#FD6E00"}
data modify storage rlk:hud v.extra[15] set value {text:"",color:"#FD6E00"}
data modify storage rlk:hud v.extra[16] set value {text:"",color:"#FD6E00"}
data modify storage rlk:hud v.extra[13].text set from storage rlk:hud def.sk.be[0]
data modify storage rlk:hud v.extra[14].text set from storage rlk:hud def.sk.be[1]
data modify storage rlk:hud v.extra[15].text set from storage rlk:hud def.sk.be[2]
data modify storage rlk:hud v.extra[16].text set from storage rlk:hud def.sk.be[3]
execute if score #pn sk matches 100.. run data modify storage rlk:hud v.extra[13].color set value "#FDFF00"
execute if score #pn sk matches 100.. run data modify storage rlk:hud v.extra[14].color set value "#FDFF00"
execute if score #pn sk matches 100.. run data modify storage rlk:hud v.extra[15].color set value "#FDFF00"
execute if score #pn sk matches 100.. run data modify storage rlk:hud v.extra[16].color set value "#FDFF00"
execute if score #gr sk matches 1.. if score #n0 sk matches 1 run data modify storage rlk:hud v.extra[13] set value {text:"",color:"#FDFF03"}
execute if score #gr sk matches 1.. if score #n0 sk matches 1 run data modify storage rlk:hud v.extra[13].text set from storage rlk:hud def.sk.fu[0]
execute if score #gr sk matches 1.. if score #n0 sk matches 2 run data modify storage rlk:hud v.extra[14] set value {text:"",color:"#FDFF03"}
execute if score #gr sk matches 1.. if score #n0 sk matches 2 run data modify storage rlk:hud v.extra[14].text set from storage rlk:hud def.sk.fu[1]
execute if score #gr sk matches 1.. if score #n0 sk matches 3 run data modify storage rlk:hud v.extra[15] set value {text:"",color:"#FDFF03"}
execute if score #gr sk matches 1.. if score #n0 sk matches 3 run data modify storage rlk:hud v.extra[15].text set from storage rlk:hud def.sk.fu[2]
execute if score #gr sk matches 1.. if score #n0 sk matches 4 run data modify storage rlk:hud v.extra[16] set value {text:"",color:"#FDFF03"}
execute if score #gr sk matches 1.. if score #n0 sk matches 4 run data modify storage rlk:hud v.extra[16].text set from storage rlk:hud def.sk.fu[3]
