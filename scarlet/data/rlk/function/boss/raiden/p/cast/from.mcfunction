# 물러서는 걸음(@s = 몸): 남은 길을 남은 틱으로 나눠서
scoreboard players set #v rdm 1050
scoreboard players operation #v rdm -= #d rdm
scoreboard players operation #v rdm += #left rdm
scoreboard players remove #v rdm 1
scoreboard players operation #v rdm /= #left rdm
execute if score #v rdm matches 26.. run scoreboard players set #v rdm 25
function rlk:boss/raiden/core/go/from
