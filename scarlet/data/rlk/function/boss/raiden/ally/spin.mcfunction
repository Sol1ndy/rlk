# TO 가 보는 쪽으로 조금 돈다(@s = 표식)
function rlk:boss/raiden/ally/turned
execute if score #t rdm matches 12.. run scoreboard players set #t rdm 12
execute if score #t rdm matches ..-12 run scoreboard players set #t rdm -12
execute store result storage rlk:rdm al.d int 1 run scoreboard players get #t rdm
function rlk:boss/raiden/ally/spin_by with storage rlk:rdm al
