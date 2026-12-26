# 함께 걷는 홍련을 걷는다 (실행자 없음; flow/op/cut · flow/op/black/load · flow/cp/take · on. 몇 번 불러도 된다). 읽히지 않은 청크에 남은 것은 세대가 달라 다시 읽힐 때 지워진다(flow/cp/stale)
scoreboard players add #cpG fl 1
scoreboard players set #cpI fl 0
kill @e[type=minecraft:marker,tag=rlk_cp_to]
kill @e[type=minecraft:marker,tag=rlk_cp_bc]
execute unless entity @e[type=minecraft:marker,tag=rlk_cp,limit=1] run return 0
kill @e[type=minecraft:marker,tag=rlk_cp]
function rlk:boss/scarlet/rig/kill
