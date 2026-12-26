# 날아가는 창의 한 틱(@s = 창, 그 자리와 방향): 1.8칸. @s rdm = 남은 걸음. 친 창은 결과를 읽을 때까지 그 자리에 선다
execute if entity @s[tag=rlk_rd_pw] run return 0
scoreboard players remove @s rdm 1
execute if score @s rdm matches ..-1 run return run function rlk:boss/raiden/proj/lance/break
tp @e[tag=rlk_rd_lc,distance=..0.3] ^ ^ ^1.8 ~ ~
tp @s ^ ^ ^1.8
# 경기장의 끝이나 바닥에 닿았다
execute at @s unless entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1,distance=..25] run return run function rlk:boss/raiden/proj/lance/break
execute store result score #t rdm run data get entity @s Pos[1] 10
execute if score #t rdm matches ..2012 run function rlk:boss/raiden/proj/lance/break
