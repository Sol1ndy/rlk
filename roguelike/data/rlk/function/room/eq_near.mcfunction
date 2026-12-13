# room/zone_clean 의 반복: 목록(eqs)의 칸마다 — 범위(#nx0..#nx1, #nz0..#nz1)에 걸치면 지금 지우고, 아니면 목록(eq)에 남긴다
execute unless data storage rlk:room eqs[0] run return 0
execute store result score #cx tmp run data get storage rlk:room eqs[0].x0
execute store result score #cz tmp run data get storage rlk:room eqs[0].z0
execute store result score #cx1 tmp run data get storage rlk:room eqs[0].x1
execute store result score #cz1 tmp run data get storage rlk:room eqs[0].z1
scoreboard players set #hit tmp 0
execute if score #cx tmp <= #nx1 tmp if score #cx1 tmp >= #nx0 tmp if score #cz tmp <= #nz1 tmp if score #cz1 tmp >= #nz0 tmp run scoreboard players set #hit tmp 1
execute if score #hit tmp matches 1 run function rlk:room/erase_cell with storage rlk:room eqs[0]
execute if score #hit tmp matches 0 run data modify storage rlk:room eq append from storage rlk:room eqs[0]
data remove storage rlk:room eqs[0]
function rlk:room/eq_near
