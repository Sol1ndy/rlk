# 넘어지는 중 (@s = 플레이어; 14틱): 등이 닿는 틱 8. 7틱부터 누른 스페이스바는 기억했다가 일어날 수 있는 첫 틱(16: player/kd/lie)에 쓴다
execute if score #kdB sk matches 1.. run scoreboard players remove #kdB sk 1
execute if score #kS view matches 1 run scoreboard players set #kdB sk 10
execute if score #kdT sk matches 8 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/fx/kd_land
execute if score #kdT sk matches 14.. run function rlk:player/kd/down
