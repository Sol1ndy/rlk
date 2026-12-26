# 길어지는 찌르기의 쉬는 박(@s = 몸): 4.6칸까지 물러선다. 플레이어가 그보다 멀리 달아났으면 거기까지 따라간다
function rlk:boss/raiden/core/dist
execute if score #left rdm matches 2.. run scoreboard players remove #left rdm 1
execute if score #d rdm matches 480.. run return run function rlk:boss/raiden/core/go/draw_in
scoreboard players set #v rdm 460
scoreboard players operation #v rdm -= #d rdm
execute if score #v rdm matches ..0 run return 0
execute if score #v rdm matches 18.. run scoreboard players set #v rdm 17
scoreboard players operation #dp rdm += #v rdm
execute at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~180 0 run function rlk:boss/raiden/core/go/mv
