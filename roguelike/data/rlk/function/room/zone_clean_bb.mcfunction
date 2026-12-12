# room/zone_clean 의 반복: 이 구역의 칸(eqs)마다 범위를 넓힌다
execute unless data storage rlk:room eqs[0] run return 0
execute store result score #cx tmp run data get storage rlk:room eqs[0].x0
execute store result score #cz tmp run data get storage rlk:room eqs[0].z0
scoreboard players operation #nx0 tmp < #cx tmp
scoreboard players operation #nz0 tmp < #cz tmp
execute store result score #cx tmp run data get storage rlk:room eqs[0].x1
execute store result score #cz tmp run data get storage rlk:room eqs[0].z1
scoreboard players operation #nx1 tmp > #cx tmp
scoreboard players operation #nz1 tmp > #cz tmp
data remove storage rlk:room eqs[0]
function rlk:room/zone_clean_bb
