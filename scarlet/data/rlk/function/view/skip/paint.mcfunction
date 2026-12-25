# 색을 보낸다: 할 일 #spB, 막 시작했으면(#spT 0) 이번 틱을 시작한 틱으로
execute if score #spT sk matches 0 store result score #spG sk run time query gametime
execute if score #spT sk matches 0 run scoreboard players operation #spG sk %= #spM sk
execute store result storage rlk:skip n.g int 1 run scoreboard players get #spG sk
execute store result storage rlk:skip n.b int 1 run scoreboard players get #spB sk
function rlk:view/skip/name with storage rlk:skip n
