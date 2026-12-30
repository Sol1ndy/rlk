# 자리 stand: 시계의 앞 제자리, 가운데에서 6.8칸. 카메라가 보던 쪽에서 20도 비켜선 데부터 돌아가며 설 수 있는 첫 자리: 한 발이 그녀와 플레이어의 사이로 들어오지 않게. 1 = 찾았다
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~20 0 positioned ^ ^ ^6.8 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~-20 0 positioned ^ ^ ^6.8 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~40 0 positioned ^ ^ ^6.8 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~-40 0 positioned ^ ^ ^6.8 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~65 0 positioned ^ ^ ^6.8 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~-65 0 positioned ^ ^ ^6.8 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~90 0 positioned ^ ^ ^6.8 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~-90 0 positioned ^ ^ ^6.8 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~120 0 positioned ^ ^ ^6.8 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~-120 0 positioned ^ ^ ^6.8 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~150 0 positioned ^ ^ ^6.8 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~-150 0 positioned ^ ^ ^6.8 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~180 0 positioned ^ ^ ^6.8 if function rlk:mboss/mv/ok run return run function rlk:boss/raiden/core/blink/take
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] facing entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1] feet rotated ~ 0 positioned ^ ^ ^6.8 run return run function rlk:boss/raiden/core/blink/take
return fail
