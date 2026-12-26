# 발을 떼는 틱(@s = 몸): core/go/last. 경기장의 끝에서 막히면 끝을 따라 걷는다
execute at @s unless entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1,distance=..21.95] facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 if function rlk:boss/raiden/core/rim/walk run return 1
function rlk:boss/raiden/core/go/last
