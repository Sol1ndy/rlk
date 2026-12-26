# 퍼지는 고리의 한 틱(@s = 고리의 가운데, 그 자리): 한 틱에 0.8칸. 점수 = 떠난 지 몇 걸음
scoreboard players add @s rdm 1
execute if score @s rdm matches 0..4 run return run function rlk:boss/raiden/proj/ring/b/0
execute if score @s rdm matches 5..9 run return run function rlk:boss/raiden/proj/ring/b/1
execute if score @s rdm matches 10..14 run return run function rlk:boss/raiden/proj/ring/b/2
execute if score @s rdm matches 15..19 run return run function rlk:boss/raiden/proj/ring/b/3
execute if score @s rdm matches 20..20 run return run function rlk:boss/raiden/proj/ring/b/4
kill @s
