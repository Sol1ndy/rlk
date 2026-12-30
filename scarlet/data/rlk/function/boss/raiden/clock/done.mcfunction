# 바퀴가 끝났다(@s = 몸): 5개를 막았으면 빈틈, 아니면 이 틱에 같은 바퀴가 다시
function rlk:boss/raiden/core/pat/off
execute if score #rok rdm matches 5.. run return run function rlk:boss/raiden/clock/open
function rlk:boss/raiden/clock/round
