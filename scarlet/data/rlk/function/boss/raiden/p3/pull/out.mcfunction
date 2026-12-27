# 몸이 그 자리로 간다(@s = 몸, 이 틱의 그녀는 크기가 0 이다): 플레이어를 본다
execute at @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ ~
kill @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1]
scoreboard players set #dc rdm -2
execute at @s run function rlk:boss/raiden/rig3/follow_now
