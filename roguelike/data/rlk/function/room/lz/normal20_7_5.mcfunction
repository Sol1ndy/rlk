# 구역 건설 (normal20_7, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 20 -41 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 39 -41 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -59 201 21 -41 208 38 minecraft:air
execute if score #zs room matches 2 run fill -59 209 21 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 20 -21 200 39 minecraft:red_sand
execute if score #zs room matches 2 run fill -21 201 20 -21 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -40 201 20 -22 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -40 201 39 -22 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -40 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 3 run fill -40 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -43 200 31 -41 200 32 minecraft:sand
execute if score #zs room matches 3 run fill -41 200 30 -38 200 31 minecraft:sandstone
execute if score #zs room matches 3 run fill -53 200 22 -49 200 25 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill -60 206 25 -60 209 28 minecraft:terracotta
execute if score #zs room matches 3 run fill -60 209 33 -60 210 33 minecraft:terracotta
execute if score #zs room matches 3 run fill -60 206 24 -60 208 24 minecraft:sandstone
execute if score #zs room matches 3 run fill -60 204 25 -60 204 30 minecraft:sandstone
execute if score #zs room matches 3 run fill -60 202 23 -60 203 23 minecraft:terracotta
execute if score #zs room matches 3 run fill -60 209 26 -60 210 31 minecraft:sandstone
execute if score #zs room matches 3 run fill -56 201 20 -53 202 20 minecraft:sandstone
execute if score #zs room matches 3 run fill -53 207 20 -50 210 20 minecraft:sandstone
execute if score #zs room matches 3 run fill -59 201 20 -54 204 20 minecraft:terracotta
execute if score #zs room matches 4 run fill -48 210 20 -48 210 20 minecraft:sandstone
execute if score #zs room matches 4 run fill -54 207 20 -54 207 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -54 202 39 -49 203 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -59 203 39 -58 205 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -46 210 39 -42 210 39 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -49 207 39 -44 208 39 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -48 208 39 -44 208 39 minecraft:terracotta
execute if score #zs room matches 4 run fill -60 203 39 -59 205 39 minecraft:terracotta
execute if score #zs room matches 4 run fill -21 204 22 -21 206 25 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -21 202 28 -21 205 29 minecraft:sandstone
execute if score #zs room matches 4 run fill -21 207 23 -21 210 23 minecraft:terracotta
execute if score #zs room matches 4 run fill -21 205 30 -21 205 30 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -21 201 22 -21 204 26 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -21 205 27 -21 207 32 minecraft:terracotta
execute if score #zs room matches 4 run fill -37 205 20 -37 207 20 minecraft:sandstone
execute if score #zs room matches 4 run fill -31 204 20 -29 207 20 minecraft:sandstone
execute if score #zs room matches 4 run fill -29 202 20 -24 203 20 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill -29 208 20 -27 210 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -36 202 20 -36 205 20 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -31 203 39 -27 206 39 minecraft:sandstone
execute if score #zs room matches 4 run fill -31 204 39 -28 204 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -39 210 39 -38 210 39 minecraft:sandstone
execute if score #zs room matches 4 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 20 -41 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 21 -41 210 38 minecraft:air
execute if score #zs room matches 4 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 4 run fill -44 201 21 -44 201 25 minecraft:red_sand
execute if score #zs room matches 4 run fill -40 201 21 -39 201 21 minecraft:red_sand
execute if score #zs room matches 4 run fill -23 201 21 -23 201 23 minecraft:red_sand
execute if score #zs room matches 4 run fill -39 201 22 -39 201 25 minecraft:red_sand
execute if score #zs room matches 4 run fill -32 201 23 -32 201 24 minecraft:red_sand
execute if score #zs room matches 4 run fill -33 201 24 -33 201 26 minecraft:red_sand
execute if score #zs room matches 4 run fill -43 201 25 -40 201 25 minecraft:red_sand
execute if score #zs room matches 4 run fill -34 201 25 -34 201 26 minecraft:red_sand
execute if score #zs room matches 4 run fill -27 201 25 -26 201 26 minecraft:red_sand
execute if score #zs room matches 4 run fill -46 201 26 -45 201 26 minecraft:red_sand
execute if score #zs room matches 4 run fill -28 201 26 -28 201 26 minecraft:red_sand
execute if score #zs room matches 4 run fill -32 201 27 -32 201 31 minecraft:red_sand
execute if score #zs room matches 4 run fill -29 201 27 -29 201 31 minecraft:red_sand
execute if score #zs room matches 4 run fill -31 201 31 -30 201 31 minecraft:red_sand
execute if score #zs room matches 4 run fill -43 201 21 -41 201 24 minecraft:sandstone
execute if score #zs room matches 4 run fill -43 202 21 -41 202 24 minecraft:red_sand
execute if score #zs room matches 4 run fill -24 201 21 -24 201 22 minecraft:sandstone
execute if score #zs room matches 4 run fill -24 202 21 -24 202 22 minecraft:red_sand
execute if score #zs room matches 4 run fill -40 201 22 -40 201 24 minecraft:sandstone
execute if score #zs room matches 4 run fill -40 202 22 -40 202 24 minecraft:red_sand
execute if score #zs room matches 4 run fill -32 201 25 -28 201 25 minecraft:sandstone
execute if score #zs room matches 4 run fill -32 202 25 -28 202 25 minecraft:red_sand
execute if score #zs room matches 4 run fill -32 201 26 -29 201 26 minecraft:sandstone
execute if score #zs room matches 4 run fill -32 202 26 -29 202 26 minecraft:red_sand
execute if score #zs room matches 4 run fill -31 201 27 -30 201 30 minecraft:sandstone
execute if score #zs room matches 4 run fill -31 202 27 -30 202 30 minecraft:red_sand
execute if score #zs room matches 4 run fill -24 201 23 -24 201 23 minecraft:terracotta
execute if score #zs room matches 4 run fill -24 202 23 -24 202 23 minecraft:red_sand
execute if score #zs room matches 4 run fill -31 201 21 -31 202 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -31 203 21 -31 203 23 minecraft:red_sand
execute if score #zs room matches 4 run fill -27 201 21 -25 202 24 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -27 203 21 -25 203 24 minecraft:red_sand
execute if score #zs room matches 4 run fill -30 201 22 -28 202 24 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -30 203 22 -28 203 24 minecraft:red_sand
execute if score #zs room matches 4 run fill -30 201 21 -28 202 21 minecraft:terracotta
execute if score #zs room matches 4 run fill -30 203 21 -28 203 21 minecraft:red_sand
execute if score #zs room matches 4 run fill -31 201 24 -31 202 24 minecraft:terracotta
execute if score #zs room matches 4 run fill -31 203 24 -31 203 24 minecraft:red_sand
execute if score #zs room matches 4 run fill -51 201 28 -51 205 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -51 206 28 -51 206 29 minecraft:red_sand
execute if score #zs room matches 4 run fill -36 201 38 -31 205 38 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -36 206 38 -31 206 38 minecraft:red_sand
execute if score #zs room matches 4 run fill -52 201 28 -52 205 29 minecraft:terracotta
execute if score #zs room matches 4 run fill -52 206 28 -52 206 29 minecraft:red_sand
execute if score #zs room matches 4 run fill -31 201 34 -31 206 35 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -31 207 34 -31 207 35 minecraft:red_sand
execute if score #zs room matches 4 run fill -30 201 34 -30 206 35 minecraft:terracotta
execute if score #zs room matches 4 run fill -30 207 34 -30 207 35 minecraft:red_sand
execute if score #zs room matches 4 positioned -59 201 26 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 4 positioned -46 201 34 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 4 positioned -50 201 35 run function rlk:room/prop/sd_rock
execute if score #zs room matches 4 positioned -53 201 37 run function rlk:room/prop/sd_rock
execute if score #zs room matches 4 positioned -46 201 36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -41 201 29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -56 201 24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -33 202 26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -34 201 23 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -36 201 23 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -39 201 29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -45 201 37 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -58 201 29 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -29 204 24 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -58 201 33 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -32 202 29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -33 201 27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 run setblock -52 207 28 minecraft:dead_bush keep
return 5
