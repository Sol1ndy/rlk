# @s = 치는 것, 맞을 자리의 바닥에서 그것이 가는 쪽으로: 판정을 놓는다. 다음 틱에 치고, 그다음 틱에 결과를 읽는다
tag @s add rlk_rd_pd
scoreboard players set #pr rdm 2
execute if entity @s[tag=rlk_rd_pl] run return run function rlk:boss/raiden/proj/lance/strike
function rlk:boss/raiden/proj/line/strike
