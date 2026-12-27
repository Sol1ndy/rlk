# 장면 없이 3페이즈의 처음으로(@s = 몸). 이미 3페이즈면 처음부터 다시
execute if score @s grgT matches 1.. run function rlk:bal/grog/end
execute if score #kd rdm matches 1.. run function rlk:boss/raiden/core/kd/end
function rlk:boss/raiden/core/pat/cut
function rlk:boss/raiden/p2/still
function rlk:boss/raiden/p3/alone
