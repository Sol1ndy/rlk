# 창이 친 결과(@s = 창, 그 자리와 방향): 막혔거나 맞았으면 부서지고, 피했으면 가던 길을 간다
tag @s remove rlk_rd_pw
execute unless score #res rdm matches 0..3 run return 0
execute if score #res rdm matches 1..3 at @e[tag=rlk_body,limit=1] positioned ~ 202.25 ~ facing entity @s feet positioned ^ ^ ^0.6 rotated as @s run function rlk:boss/raiden/fx/snd/strike
execute if score #res rdm matches 1..3 at @e[tag=rlk_body,limit=1] positioned ~ 202.25 ~ facing entity @s feet positioned ^ ^ ^0.6 rotated as @s run function rlk:boss/raiden/fx/p/sparks {n:5}
execute if score #res rdm matches 1..3 at @e[tag=rlk_body,limit=1] positioned ~ 202.25 ~ facing entity @s feet positioned ^ ^ ^0.6 rotated as @s run function rlk:boss/raiden/fx/p/burst {r:6}
execute at @e[tag=rlk_body,limit=1] positioned ~ 202.25 ~ facing entity @s feet positioned ^ ^ ^0.6 rotated as @s run function rlk:boss/raiden/fx/snd/lance_hit
function rlk:boss/raiden/proj/lance/break
