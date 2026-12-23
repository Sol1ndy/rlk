data modify storage rlk:hud v.extra[17] set value {text:"",color:"#FDFF01",extra:[{text:"",color:"#FDFF00"}]}
$data modify storage rlk:hud v.extra[17].text set from storage rlk:hud def.flash_bu[$(n)][$(k)]
$data modify storage rlk:hud v.extra[17].extra[0].text set from storage rlk:hud def.sk.bu[$(n)]
