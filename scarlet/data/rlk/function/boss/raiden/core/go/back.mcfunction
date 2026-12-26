# 너무 가깝다(@s = 몸): 2.2칸까지 물러선다
scoreboard players set #v rdm 220
scoreboard players operation #v rdm -= #d rdm
execute if score #v rdm matches 26.. run scoreboard players set #v rdm 25
execute if score #left rdm matches 2.. run scoreboard players remove #left rdm 1
function rlk:boss/raiden/core/go/from
