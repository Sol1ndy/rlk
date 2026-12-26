# 빠르기를 #v 쪽으로 0.2칸까지 바꾸고 그만큼 간다(@s = 몸)
execute if score #gone rdm matches 1 run return 0
scoreboard players operation #t rdm = #gv rdm
scoreboard players add #t rdm 20
scoreboard players operation #v rdm < #t rdm
scoreboard players remove #t rdm 40
scoreboard players operation #v rdm > #t rdm
scoreboard players operation #gv rdm = #v rdm
execute if score #v rdm matches 1.. run return run function rlk:boss/raiden/p2/glide/fwd
execute if score #v rdm matches 0 run return 0
scoreboard players set #v rdm 0
scoreboard players operation #v rdm -= #gv rdm
function rlk:boss/raiden/core/go/from
