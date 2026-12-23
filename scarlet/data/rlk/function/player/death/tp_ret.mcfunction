# @s = 플레이어 (macro: dim x y z yaw = 죽은 자리): 그 자리로, 아바타도 함께(view/sync)
$execute in $(dim) run tp @s $(x) $(y) $(z) $(yaw) 0
function rlk:view/sync
