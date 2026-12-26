# 부른 쪽이 보는 방향으로 #v (1/100칸, 60까지) 걷는다(@s = 몸, 몸의 방향은 그대로). 막혔거나 경기장의 끝이면 서 있는다
execute if score #v rdm matches 11..20 run return run function rlk:boss/raiden/core/go/v/1
execute if score #v rdm matches 21..30 run return run function rlk:boss/raiden/core/go/v/2
execute if score #v rdm matches 31..40 run return run function rlk:boss/raiden/core/go/v/3
execute if score #v rdm matches 41..50 run return run function rlk:boss/raiden/core/go/v/4
execute if score #v rdm matches 51..60 run return run function rlk:boss/raiden/core/go/v/5
function rlk:boss/raiden/core/go/v/0
