# 1페이즈까지의 싸움이 끝났다(예약, 부르는 이 없음): 이긴 것으로 치지 않고 거둔다. 스토리에서는 flow/door/won 이 거두고 이어 간다
execute if score #mbTest mb matches 1 run return run function rlk:mboss/test/end
execute if score #flBs fl matches 1 run return run function rlk:flow/door/won
function rlk:mboss/cleanup
