# 이번 틱에 장면을 건너뛰면 1: 점프 키를 다 누르고 있었거나(view/skip/tick), 시험이 정한 틱(#skp hr)이다.
execute if score #skp hr matches 1.. if score #skp hr = #sq hr run return 1
return run function rlk:view/skip/tick
