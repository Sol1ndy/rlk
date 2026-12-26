# 2.4칸까지 다가서는 걸음(@s = 몸): core/go/pace 와 같은 셈
scoreboard players operation #v rdm = #d rdm
scoreboard players remove #v rdm 240
scoreboard players operation #v rdm /= #left rdm
scoreboard players operation #v rdm += #dv rdm
execute if score #v rdm matches 56.. run scoreboard players set #v rdm 55
execute if score #v rdm matches ..0 run return 0
function rlk:boss/raiden/core/go/to
