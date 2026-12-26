# 서 있는다(@s = 몸): 미끄러지고 있었으면 줄여서 선다
execute if score #gv rdm matches 0 run return 0
scoreboard players set #v rdm 0
function rlk:boss/raiden/p2/glide/go
