# 찢어진 북 #t5 개로(@s = 몸)
scoreboard players operation #tst rdm = #t5 rdm
scoreboard players add #tst rdm 71
function rlk:boss/raiden/test/enter
scoreboard players operation #tst rdm = #t5 rdm
scoreboard players add #tst rdm 11
