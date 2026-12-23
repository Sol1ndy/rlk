# 넘어지는 중 (@s = 플레이어; 14틱): 등이 닿는 틱 8. 마지막 8틱에 누른 스페이스바는 기억했다가 완전히 넘어진 틱에 쓴다
execute if score #kdB sk matches 1.. run scoreboard players remove #kdB sk 1
execute if predicate rlk:in_jump run scoreboard players set #kdB sk 8
execute if score #kdT sk matches 8 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/fx/kd_land
execute if score #kdT sk matches 14.. run function rlk:player/kd/down
