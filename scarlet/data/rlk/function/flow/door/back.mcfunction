# 문 앞으로 (@s = 플레이어; 라이덴과의 싸움에서 쓰러짐 · 취소됨 · 시작을 받지 않음: 이야기 9 앞의 flow/arena/back 이 이리로 온다. 장면 g 중의 다시 접속도). 대화 없이 SPACE 부터 다시.
# 사망 공간에서 돌아오는 길이면(#dthFin, 화면은 이미 검다) 바로, 그 밖에는 검은 화면을 지나
function rlk:flow/door/stand
execute if score #dthFin tmp matches 1 run return run function rlk:flow/go with storage rlk:flow cp
function rlk:flow/op/black/on {k:4,in:0}
