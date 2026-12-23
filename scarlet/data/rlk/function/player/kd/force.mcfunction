# 반드시 넘어뜨린다 (@s = 플레이어; 홍련의 귀혼 연참을 막지 못했을 때, 보스 모듈이 부른다): 슈퍼아머를 깨고 넘어뜨린다. 때린 쪽의 표식(rlk_plkb_source)이
# 있으면 그 반대쪽으로 넘어진다
# 템페스트의 무적은 이것도 막는다
execute if score #inv sk matches 1 run return 0
execute if score #sa sk matches 1 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/fx/sa_break
scoreboard players set #sa sk 0
function rlk:player/kd/start
