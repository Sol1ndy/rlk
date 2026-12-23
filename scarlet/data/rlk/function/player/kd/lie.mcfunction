# 누워 있는 매 틱 (@s = 플레이어): 스페이스바 = 빠르게 일어나기, #kdLie 틱이 지나면 천천히
execute if predicate rlk:in_jump run return run function rlk:player/kd/kip
execute if score #kdT sk >= #kdLie sk run function rlk:player/kd/slow
