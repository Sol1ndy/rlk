# (매크로 x y z; 오버월드에서; settings/room/sk/seat) 받침을 그 자리로. 없으면 놓는다: 틱 사이의 자리는 클라이언트가 세 틱에 걸쳐 잇는다
$execute unless entity @e[type=minecraft:item_display,tag=rlk_dth_seat,limit=1] run summon minecraft:item_display $(x) $(y) $(z) {Tags:["rlk_dth","rlk_dth_seat"],teleport_duration:3}
$tp @e[type=minecraft:item_display,tag=rlk_dth_seat] $(x) $(y) $(z)
