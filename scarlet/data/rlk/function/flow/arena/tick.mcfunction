# 경기장 입구 (단계 5; @s = 살아 있는 플레이어, at @s). 몸이 틈(x 879..881, z 33..34)을 지나 경기장 안(맵 arena.entry: x 878 ~ 884 에서
# z < 33)에 들어서면 홍련전(flow/arena/enter)
execute in minecraft:overworld if entity @e[tag=rlk_body,x=878,y=199,z=24,dx=6,dy=8,dz=8,limit=1] run function rlk:flow/arena/enter
