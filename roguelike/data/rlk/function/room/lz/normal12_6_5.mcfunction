# 구역 건설 (normal12_6, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 0 19 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 1 19 208 19 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 19 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 20 19 200 39 minecraft:red_sand
execute if score #zs room matches 2 run fill 0 201 20 0 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 39 19 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 20 19 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 20 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 0 39 200 19 minecraft:red_sand
execute if score #zs room matches 3 run fill 39 201 0 39 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 20 201 0 38 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 20 201 1 38 208 19 minecraft:air
execute if score #zs room matches 3 run fill 20 209 1 38 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 20 39 200 39 minecraft:red_sand
execute if score #zs room matches 4 run fill 39 201 20 39 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 20 201 39 38 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 20 201 20 38 208 38 minecraft:air
execute if score #zs room matches 4 run fill 20 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 35 200 15 37 200 18 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 6 200 19 8 200 20 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 32 200 15 33 200 17 minecraft:sandstone
execute if score #zs room matches 5 run fill 23 200 18 24 200 21 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 19 200 2 22 200 5 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 23 200 24 27 200 26 minecraft:sandstone
execute if score #zs room matches 5 run fill 1 200 11 3 200 14 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 3 200 31 4 200 32 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 1 200 34 2 200 35 minecraft:sand
execute if score #zs room matches 5 run fill 7 200 28 11 200 29 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 11 200 1 14 200 2 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 7 200 25 10 200 27 minecraft:sand
execute if score #zs room matches 5 run fill 2 200 10 4 200 12 minecraft:sand
execute if score #zs room matches 5 run fill 0 201 13 0 201 14 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 0 210 0 0 210 2 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 0 207 10 0 209 13 minecraft:sandstone
execute if score #zs room matches 5 run fill 0 206 13 0 206 13 minecraft:sandstone
execute if score #zs room matches 5 run fill 0 201 6 0 204 8 minecraft:terracotta
execute if score #zs room matches 5 run fill 1 208 0 4 208 0 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 10 204 0 12 204 0 minecraft:sandstone
execute if score #zs room matches 5 run fill 2 201 0 4 201 0 minecraft:terracotta
execute if score #zs room matches 5 run fill 0 206 26 0 206 28 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 0 203 31 0 205 32 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 0 201 33 0 201 37 minecraft:terracotta
execute if score #zs room matches 5 run fill 0 209 27 0 210 30 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 3 206 39 4 208 39 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 3 204 39 5 206 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 9 207 39 14 208 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 8 206 39 11 207 39 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 12 202 39 14 203 39 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 39 205 0 39 206 2 minecraft:terracotta
execute if score #zs room matches 5 run fill 39 204 0 39 205 5 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 39 202 8 39 204 11 minecraft:sandstone
execute if score #zs room matches 5 run fill 39 207 1 39 208 6 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 35 204 0 35 207 0 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 24 207 0 26 207 0 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 39 202 30 39 203 32 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 39 209 28 39 209 33 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 39 207 25 39 209 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 30 201 39 34 201 39 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 28 209 39 31 209 39 minecraft:sandstone
execute if score #zs room matches 5 run fill 30 201 39 34 203 39 minecraft:sandstone
execute if score #zs room matches 5 run fill 30 202 39 35 205 39 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 1 19 210 19 minecraft:air
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 38 minecraft:air
execute if score #zs room matches 5 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 1 38 210 19 minecraft:air
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 38 minecraft:air
execute if score #zs room matches 5 run fill 8 201 6 8 201 7 minecraft:red_sand
execute if score #zs room matches 5 run fill 7 201 7 7 201 15 minecraft:red_sand
execute if score #zs room matches 5 run fill 9 201 8 15 201 8 minecraft:red_sand
execute if score #zs room matches 5 run fill 15 201 9 15 201 9 minecraft:red_sand
execute if score #zs room matches 5 run fill 8 201 11 8 201 11 minecraft:red_sand
execute if score #zs room matches 5 run fill 20 201 11 20 201 13 minecraft:red_sand
execute if score #zs room matches 5 run fill 6 201 12 6 201 14 minecraft:red_sand
execute if score #zs room matches 5 run fill 21 201 12 23 201 12 minecraft:red_sand
execute if score #zs room matches 5 run fill 23 201 13 24 201 13 minecraft:red_sand
execute if score #zs room matches 5 run fill 13 201 14 14 201 14 minecraft:red_sand
execute if score #zs room matches 5 run fill 18 201 14 18 201 15 minecraft:red_sand
execute if score #zs room matches 5 run fill 24 201 14 24 201 15 minecraft:red_sand
execute if score #zs room matches 5 run fill 8 201 15 8 201 16 minecraft:red_sand
execute if score #zs room matches 5 run fill 12 201 15 13 201 15 minecraft:red_sand
execute if score #zs room matches 5 run fill 19 201 15 23 201 15 minecraft:red_sand
execute if score #zs room matches 5 run fill 9 201 16 12 201 16 minecraft:red_sand
execute if score #zs room matches 5 run fill 9 201 17 11 201 17 minecraft:red_sand
execute if score #zs room matches 5 run fill 15 201 25 17 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill 20 201 29 21 201 30 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 29 35 201 33 minecraft:red_sand
execute if score #zs room matches 5 run fill 22 201 30 22 201 32 minecraft:red_sand
execute if score #zs room matches 5 run fill 30 201 30 30 201 33 minecraft:red_sand
execute if score #zs room matches 5 run fill 36 201 30 36 201 36 minecraft:red_sand
execute if score #zs room matches 5 run fill 11 201 31 11 201 32 minecraft:red_sand
execute if score #zs room matches 5 run fill 21 201 31 21 201 31 minecraft:red_sand
execute if score #zs room matches 5 run fill 23 201 31 23 201 37 minecraft:red_sand
execute if score #zs room matches 5 run fill 29 201 31 29 201 33 minecraft:red_sand
execute if score #zs room matches 5 run fill 37 201 31 37 201 35 minecraft:red_sand
execute if score #zs room matches 5 run fill 9 201 32 10 201 33 minecraft:red_sand
execute if score #zs room matches 5 run fill 24 201 32 24 201 36 minecraft:red_sand
execute if score #zs room matches 5 run fill 28 201 32 28 201 33 minecraft:red_sand
execute if score #zs room matches 5 run fill 8 201 33 8 201 38 minecraft:red_sand
execute if score #zs room matches 5 run fill 26 201 33 27 201 33 minecraft:red_sand
execute if score #zs room matches 5 run fill 9 201 34 9 201 34 minecraft:red_sand
execute if score #zs room matches 5 run fill 15 201 34 15 201 34 minecraft:red_sand
execute if score #zs room matches 5 run fill 26 201 34 26 201 38 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 34 35 201 37 minecraft:red_sand
execute if score #zs room matches 5 run fill 7 201 35 7 201 37 minecraft:red_sand
execute if score #zs room matches 5 run fill 25 201 35 25 201 37 minecraft:red_sand
execute if score #zs room matches 5 run fill 16 201 36 16 201 38 minecraft:red_sand
execute if score #zs room matches 5 run fill 22 201 36 22 201 38 minecraft:red_sand
execute if score #zs room matches 5 run fill 17 201 37 17 201 38 minecraft:red_sand
execute if score #zs room matches 5 run fill 21 201 37 21 201 38 minecraft:red_sand
execute if score #zs room matches 5 run fill 9 201 38 9 201 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 15 201 38 15 201 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 18 201 38 20 201 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 32 201 38 32 201 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 8 201 8 8 201 10 minecraft:sandstone
execute if score #zs room matches 6 run fill 8 202 8 8 202 10 minecraft:red_sand
execute if score #zs room matches 6 run fill 9 201 9 14 201 9 minecraft:sandstone
execute if score #zs room matches 6 run fill 9 202 9 14 202 9 minecraft:red_sand
execute if score #zs room matches 6 run fill 9 201 10 12 201 14 minecraft:sandstone
execute if score #zs room matches 6 run fill 9 202 10 12 202 14 minecraft:red_sand
execute if score #zs room matches 6 run fill 8 201 12 8 201 14 minecraft:sandstone
execute if score #zs room matches 6 run fill 8 202 12 8 202 14 minecraft:red_sand
execute if score #zs room matches 6 run fill 19 201 12 19 201 14 minecraft:sandstone
execute if score #zs room matches 6 run fill 19 202 12 19 202 14 minecraft:red_sand
execute if score #zs room matches 6 run fill 21 201 13 22 201 14 minecraft:sandstone
execute if score #zs room matches 6 run fill 21 202 13 22 202 14 minecraft:red_sand
execute if score #zs room matches 6 run fill 20 201 14 20 201 14 minecraft:sandstone
execute if score #zs room matches 6 run fill 20 202 14 20 202 14 minecraft:red_sand
execute if score #zs room matches 6 run fill 23 201 14 23 201 14 minecraft:sandstone
execute if score #zs room matches 6 run fill 23 202 14 23 202 14 minecraft:red_sand
execute if score #zs room matches 6 run fill 9 201 15 11 201 15 minecraft:sandstone
execute if score #zs room matches 6 run fill 9 202 15 11 202 15 minecraft:red_sand
execute if score #zs room matches 6 run fill 16 201 26 16 201 26 minecraft:sandstone
execute if score #zs room matches 6 run fill 16 202 26 16 202 26 minecraft:red_sand
execute if score #zs room matches 6 run fill 20 201 31 20 201 37 minecraft:sandstone
execute if score #zs room matches 6 run fill 20 202 31 20 202 37 minecraft:red_sand
execute if score #zs room matches 6 run fill 21 201 32 21 201 36 minecraft:sandstone
execute if score #zs room matches 6 run fill 21 202 32 21 202 36 minecraft:red_sand
execute if score #zs room matches 6 run fill 11 201 33 11 201 38 minecraft:sandstone
execute if score #zs room matches 6 run fill 11 202 33 11 202 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 22 201 33 22 201 35 minecraft:sandstone
execute if score #zs room matches 6 run fill 22 202 33 22 202 35 minecraft:red_sand
execute if score #zs room matches 6 run fill 10 201 34 10 201 38 minecraft:sandstone
execute if score #zs room matches 6 run fill 10 202 34 10 202 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 12 201 34 14 201 38 minecraft:sandstone
execute if score #zs room matches 6 run fill 12 202 34 14 202 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 16 201 34 19 201 35 minecraft:sandstone
execute if score #zs room matches 6 run fill 16 202 34 19 202 35 minecraft:red_sand
execute if score #zs room matches 6 run fill 27 201 34 31 201 38 minecraft:sandstone
execute if score #zs room matches 6 run fill 27 202 34 31 202 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 9 201 35 9 201 37 minecraft:sandstone
execute if score #zs room matches 6 run fill 9 202 35 9 202 37 minecraft:red_sand
execute if score #zs room matches 6 run fill 15 201 35 15 201 37 minecraft:sandstone
execute if score #zs room matches 6 run fill 15 202 35 15 202 37 minecraft:red_sand
execute if score #zs room matches 6 run fill 17 201 36 19 201 36 minecraft:sandstone
execute if score #zs room matches 6 run fill 17 202 36 19 202 36 minecraft:red_sand
execute if score #zs room matches 6 run fill 18 201 37 19 201 37 minecraft:sandstone
execute if score #zs room matches 6 run fill 18 202 37 19 202 37 minecraft:red_sand
execute if score #zs room matches 6 run fill 15 201 26 15 201 26 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 15 202 26 15 202 26 minecraft:red_sand
execute if score #zs room matches 6 run fill 17 201 26 17 201 26 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 17 202 26 17 202 26 minecraft:red_sand
execute if score #zs room matches 6 run fill 19 201 11 19 201 11 minecraft:terracotta
execute if score #zs room matches 6 run fill 19 202 11 19 202 11 minecraft:red_sand
execute if score #zs room matches 6 run fill 16 201 27 16 202 27 minecraft:sandstone
execute if score #zs room matches 6 run fill 16 203 27 16 203 27 minecraft:red_sand
execute if score #zs room matches 6 run fill 15 201 10 17 202 11 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 15 203 10 17 203 11 minecraft:red_sand
execute if score #zs room matches 6 run fill 13 201 12 14 202 13 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 13 203 12 14 203 13 minecraft:red_sand
execute if score #zs room matches 6 run fill 15 201 27 15 202 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 15 203 27 15 203 27 minecraft:red_sand
execute if score #zs room matches 6 run fill 17 201 27 17 202 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 17 203 27 17 203 27 minecraft:red_sand
execute if score #zs room matches 6 run fill 13 201 10 14 202 11 minecraft:terracotta
execute if score #zs room matches 6 run fill 13 203 10 14 203 11 minecraft:red_sand
execute if score #zs room matches 6 run fill 18 201 10 18 202 13 minecraft:terracotta
execute if score #zs room matches 6 run fill 18 203 10 18 203 13 minecraft:red_sand
execute if score #zs room matches 6 run fill 15 201 12 17 202 13 minecraft:terracotta
execute if score #zs room matches 6 run fill 15 203 12 17 203 13 minecraft:red_sand
execute if score #zs room matches 6 run fill 12 201 28 14 203 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 12 204 28 14 204 29 minecraft:red_sand
execute if score #zs room matches 6 run fill 18 201 28 19 203 31 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 18 204 28 19 204 31 minecraft:red_sand
execute if score #zs room matches 6 run fill 15 201 30 17 203 33 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 15 204 30 17 204 33 minecraft:red_sand
execute if score #zs room matches 6 run fill 15 201 28 17 203 29 minecraft:terracotta
execute if score #zs room matches 6 run fill 15 204 28 17 204 29 minecraft:red_sand
execute if score #zs room matches 6 run fill 12 201 30 14 203 33 minecraft:terracotta
execute if score #zs room matches 6 run fill 12 204 30 14 204 33 minecraft:red_sand
execute if score #zs room matches 6 run fill 18 201 32 19 203 33 minecraft:terracotta
execute if score #zs room matches 6 run fill 18 204 32 19 204 33 minecraft:red_sand
execute if score #zs room matches 6 run fill 29 201 9 30 205 9 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 29 206 9 30 206 9 minecraft:red_sand
execute if score #zs room matches 6 run fill 29 201 10 29 205 10 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 29 206 10 29 206 10 minecraft:red_sand
execute if score #zs room matches 6 run fill 30 201 10 30 205 10 minecraft:terracotta
execute if score #zs room matches 6 run fill 30 206 10 30 206 10 minecraft:red_sand
execute if score #zs room matches 6 run fill 35 201 3 35 206 3 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 35 207 3 35 207 3 minecraft:red_sand
execute if score #zs room matches 6 run fill 34 201 4 36 206 4 minecraft:terracotta
execute if score #zs room matches 6 run fill 34 207 4 36 207 4 minecraft:red_sand
execute if score #zs room matches 6 run fill 35 201 5 35 206 5 minecraft:terracotta
execute if score #zs room matches 6 run fill 35 207 5 35 207 5 minecraft:red_sand
execute if score #zs room matches 6 run fill 30 201 1 31 207 1 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 30 208 1 31 208 1 minecraft:red_sand
execute if score #zs room matches 6 run fill 29 201 2 29 207 3 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 29 208 2 29 208 3 minecraft:red_sand
execute if score #zs room matches 6 run fill 29 201 1 29 207 1 minecraft:terracotta
execute if score #zs room matches 6 run fill 29 208 1 29 208 1 minecraft:red_sand
execute if score #zs room matches 6 run fill 30 201 2 31 207 3 minecraft:terracotta
execute if score #zs room matches 6 run fill 30 208 2 31 208 3 minecraft:red_sand
execute if score #zs room matches 6 positioned 32 201 17 run function rlk:room/prop/sd_rock
execute if score #zs room matches 6 positioned 29 201 17 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 6 positioned 29 203 37 run function rlk:room/prop/sd_rock
execute if score #zs room matches 6 positioned 1 201 3 run function rlk:room/prop/sd_rock
execute if score #zs room matches 6 positioned 7 201 27 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 6 positioned 9 201 19 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 6 positioned 4 201 15 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 6 positioned 15 205 28 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 6 positioned 30 201 21 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 11 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 10 201 19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 1 201 22 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 23 201 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 19 201 27 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 28 201 26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 33 201 28 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 22 203 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 34 201 6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 13 201 22 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 12 201 27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 38 201 16 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 9 201 31 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 2 201 24 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 27 203 36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 4 201 4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 2 201 17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 37 201 28 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 38 201 15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 9 201 27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 15 201 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 17 205 30 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 3 201 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 14 202 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 run setblock 29 209 1 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 29 207 9 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 29 207 10 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 30 209 1 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 30 207 10 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 31 209 1 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 35 208 5 minecraft:dead_bush keep
return 7
