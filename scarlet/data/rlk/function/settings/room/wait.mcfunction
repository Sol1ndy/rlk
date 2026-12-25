# (매크로 x y z; @s = 플레이어; settings/room/p3) 돌아갈 자리의 청크가 아직이면 #wdOk 0: 한 틱 더
$execute in minecraft:overworld positioned $(x) $(y) $(z) if loaded ~ ~ ~ run return 0
scoreboard players set #wdOk tmp 0
function rlk:settings/room/white {in:0,stay:40,out:0}
