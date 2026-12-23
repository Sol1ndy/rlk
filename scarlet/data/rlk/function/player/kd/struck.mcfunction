# 강한 타격에 맞아 넘어진다 (@s = 플레이어; player/hit_in). 슈퍼아머가 있었으면(세기 2) 깨진다
execute if score #sa sk matches 1 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/fx/sa_break
scoreboard players set #sa sk 0
scoreboard players set #hitStr sk 0
execute as @e[tag=rlk_body,limit=1] at @s run function rlk:player/hit_fx
function rlk:player/kd/start
