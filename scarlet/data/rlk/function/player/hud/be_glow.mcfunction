data modify storage rlk:hud v.extra[10] set value {text:"",color:"#FEFF02"}
$data modify storage rlk:hud v.extra[10].text set from storage rlk:hud def.glow_be[$(n)]
scoreboard players set #hGl sk 5
