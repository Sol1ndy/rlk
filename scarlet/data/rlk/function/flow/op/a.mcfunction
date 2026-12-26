# 설정이 끝났다 (실행자 없음; flow/op/begin · ask): 검은 화면을 지나 장면 a. 자리에서 막 옮겨진 때(rlk:reset)는 그 자리가 스치지 않게 바로 검게
scoreboard players set #flSy fl 2
execute if score #opT fl matches 0 run return run function rlk:flow/op/black/on {k:1,in:0}
function rlk:flow/op/black/on {k:1,in:12}
