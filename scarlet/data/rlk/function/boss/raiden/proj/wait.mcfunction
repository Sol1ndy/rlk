# 친 것의 결과를 읽는다(@s = 몸). 한 틱에 두 번 읽지 않는다: 창과 바닥의 번개는 패턴의 타와 다른 틱에 친다
scoreboard players remove #pr rdm 1
execute if score #pr rdm matches 1.. run return 0
function rlk:boss/raiden/core/ev
execute as @e[type=minecraft:marker,tag=rlk_rd_pw] at @s run function rlk:boss/raiden/proj/lance/end
