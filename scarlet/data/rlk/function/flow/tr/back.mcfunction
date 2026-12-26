# 제 차례가 아닌 적 (@s = 나서지 않은 적, at @s; flow/tr/ch, #flOne fl 1 인 공터): 몸에서 6칸까지만 다가와 서서 지켜본다(rlk_fl_back). 7칸 넘게 멀어지면 다시 다가오고, 4.5칸 안으로 다가오면 마주 본 채 물러난다.
# 앞에 서 있다가 차례를 넘긴 적(rlk_fl_hold)도 그 자리에서 지켜보는 적이 된다
execute if entity @s[tag=rlk_fl_hold] run function rlk:flow/tr/ch_back
execute if entity @s[tag=rlk_fl_back] unless entity @e[tag=rlk_body,distance=..7,limit=1] run return run function rlk:flow/tr/ch_go
execute unless entity @s[tag=rlk_fl_back] if entity @e[tag=rlk_body,distance=..6,limit=1] if predicate rlk:on_ground run function rlk:flow/tr/ch_back
execute unless entity @s[tag=rlk_fl_back] run return 0
function rlk:flow/tr/ch_side
execute at @s facing entity @e[tag=rlk_body,limit=1] feet run tp @s ~ ~ ~ ~ 0
execute if entity @e[tag=rlk_body,distance=..4.5,limit=1] at @s if block ^ ^0.1 ^-0.5 #rlk:dash_pass if block ^ ^1.6 ^-0.5 #rlk:dash_pass unless block ^ ^-0.2 ^-0.5 #rlk:dash_pass run tp @s ^ ^ ^-0.11
