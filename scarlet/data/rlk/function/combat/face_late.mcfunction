# 클릭보다 늦게 온 이동 키로 나갈 쪽을 다시 정한다 (@s = 플레이어, 숄더뷰; view/cut: 타가 시작된 뒤의 두 틱, 판정이 들어가기 전이다). 남은 걸음 · 판정 · 이미 뜬 칼빛이 새 쪽으로 간다
function rlk:combat/key_mem
function rlk:combat/face
function rlk:combat/lunge
scoreboard players set @s pmTrn 0
function rlk:char/motion/turn/cut_on
execute if score @s pmArcT matches 1.. run function rlk:char/motion/arc/again
