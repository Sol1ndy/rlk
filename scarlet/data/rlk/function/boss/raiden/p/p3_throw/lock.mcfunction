# 떨어질 자리를 잠근다(@s = 몸). 걷고 있으면 가는 쪽으로 조금 더
function rlk:boss/raiden/p/drop/lock
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @e[type=minecraft:marker,tag=rlk_rd_was,limit=1,distance=..0.25] facing entity @e[type=minecraft:marker,tag=rlk_rd_was,limit=1] feet rotated ~180 0 positioned as @e[type=minecraft:marker,tag=rlk_rd_lock,limit=1] positioned ^ ^ ^0.9 if function rlk:mboss/mv/ok run tp @e[type=minecraft:marker,tag=rlk_rd_lock,limit=1] ~ ~ ~
kill @e[type=minecraft:marker,tag=rlk_rd_was,limit=1]
