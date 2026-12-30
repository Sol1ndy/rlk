# 라이덴이 앞 제자리에 나타나는 틱(@s = 몸, ai3/land): 고리가 아직 없으면 열고, 있으면 다음 바퀴를 기다린다
execute if score #ckR rdm matches 1 run return run function rlk:boss/raiden/clock/round
function rlk:boss/raiden/clock/in
