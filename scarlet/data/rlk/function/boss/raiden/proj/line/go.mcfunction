# 달리는 번개의 한 틱(@s = 머리, 그 자리와 방향): 1.1칸. @s rdm = 남은 걸음. 경기장의 끝에서 사라진다
scoreboard players remove @s rdm 1
execute if score @s rdm matches ..-1 run return run kill @s
tp @s ^ ^ ^1.1
execute at @s unless entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1,distance=..25] run return run kill @s
execute at @s run function rlk:boss/raiden/fx/p/run
