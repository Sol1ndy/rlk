# @s = 플레이어 (macro: dim x y z yaw = 죽은 자리): 그 자리로, 아바타도 함께(view/sync). 개발자 모드는 사망 공간의 기둥 위에서 '안전한 자리' 표식이
# 플레이어를 따라와 있으므로(room/fall/tick) 그것도 되돌린다
$execute in $(dim) run tp @s $(x) $(y) $(z) $(yaw) 0
function rlk:view/sync
$execute if entity @s[tag=rlk_body] in $(dim) positioned $(x) $(y) $(z) run tp @e[tag=rlk_safe,limit=1] ~ ~ ~
