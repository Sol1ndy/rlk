# 끌고 달려오기(@s = 몸): 14칸보다 멀면 12칸까지 걸어온 뒤에 시작한다. 그사이에 다가왔으면 다시 고른다
execute if score #d rdm matches ..699 run return run function rlk:boss/raiden/ai/repick
execute if score #d rdm matches ..1400 unless score #mv rdm matches 6 run return run function rlk:boss/raiden/ai/start
execute if score #d rdm matches ..1200 run return run function rlk:boss/raiden/ai/start
execute unless score #mv rdm matches 6 run function rlk:boss/raiden/ai/come0
scoreboard players remove #wt rdm 1
execute if score #wt rdm matches ..0 run return run function rlk:boss/raiden/ai/start
function rlk:mboss/mv/turn {max:13}
scoreboard players set #v rdm 12
function rlk:boss/raiden/core/go/to
function rlk:boss/raiden/ai/f/1
