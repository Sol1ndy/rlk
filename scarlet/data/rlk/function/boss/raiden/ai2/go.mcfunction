# 쉼이 끝났다(@s = 몸): 다음 패턴을 고르고, 6.5칸 안이면 바로, 더 멀면 순간이동해 와서 시작한다
function rlk:boss/raiden/core/dist
execute if score #nx rdm matches ..0 run function rlk:boss/raiden/ai2/pick
execute if score #d rdm matches 651.. if score #nx rdm matches 11..16 run return run function rlk:boss/raiden/ai2/near
execute if score #d rdm matches 651.. if score #nx rdm matches 20..21 run return run function rlk:boss/raiden/ai2/near
function rlk:boss/raiden/ai2/start
