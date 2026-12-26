# 4.2칸에 닿을 빠르기 #v(@s = 몸): 모자란 거리의 다섯째 몫에 아바타가 멀어지는 빠르기를 더한다. #t3 ~ #cap
function rlk:boss/raiden/core/dist
scoreboard players operation #v rdm = #d rdm
scoreboard players remove #v rdm 420
execute if score #v rdm matches -10..10 run scoreboard players set #v rdm 0
scoreboard players operation #v rdm /= #c5 rdm
scoreboard players operation #v rdm += #dv rdm
scoreboard players operation #v rdm < #cap rdm
scoreboard players operation #v rdm > #t3 rdm
function rlk:boss/raiden/p2/glide/go
