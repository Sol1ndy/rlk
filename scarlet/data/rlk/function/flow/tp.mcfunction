# (매크로 x y z yaw pitch; @s = 플레이어) 오버월드의 그 자리로 옮기고 아바타도(view/sync). 목적지는 맵의 바닥 지점뿐(spawn · trig · respawn). 함께 걷는 홍련도 그리로(flow/cp/put).
$execute in minecraft:overworld run tp @s $(x) $(y) $(z) $(yaw) $(pitch)
function rlk:view/sync
scoreboard players set #cpP fl -1
