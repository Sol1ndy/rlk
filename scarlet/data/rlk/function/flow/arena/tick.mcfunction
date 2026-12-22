# 경기장 입구 (단계 5; @s = 살아 있는 플레이어, at @s). 몸이 틈(x 879..881, z 33..34)을 지나 경기장 안(맵 arena.entry: x 878 ~ 884 에서
# z < 33)에 들어서면 홍련전(flow/arena/enter)
# 엔진의 시험 시작(boss/test/special)으로 이미 전투가 돌고 있으면 흐름도 홍련전 단계로 받는다(입장과 거절이 매 틱 되풀이되지 않게)
execute if score #spOn mb matches 1 run return run scoreboard players set #flSt fl 6
execute in minecraft:overworld if entity @e[tag=rlk_body,x=878,y=199,z=24,dx=6,dy=8,dz=8,limit=1] run function rlk:flow/arena/enter
