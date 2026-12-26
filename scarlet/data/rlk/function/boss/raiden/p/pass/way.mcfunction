# 달려 지나갈 길을 잰다(@s = 몸, 길의 처음): 아바타의 1.6칸 앞까지를 3틱에 나눠 간다(d). 지나간 자리의 번개는 아바타의 뒤로 5칸 더 간다(l, 10분의 1칸)
# 몸의 규칙은 사라질 때까지 쉰다
scoreboard players set #free rdm 5
function rlk:boss/raiden/core/dist
scoreboard players operation #t rdm = #d rdm
scoreboard players remove #t rdm 160
execute if score #t rdm matches ..0 run scoreboard players set #t rdm 0
execute store result storage rlk:rdm dash.d double 0.0033333 run scoreboard players get #t rdm
scoreboard players operation #t rdm = #d rdm
scoreboard players add #t rdm 500
execute store result storage rlk:rdm dash.l int 0.1 run scoreboard players get #t rdm
