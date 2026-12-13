# 구역 건설 (normal28_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:red_sand
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 39 201 0 39 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 0 38 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 1 38 208 19 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 20 39 200 39 minecraft:red_sand
execute if score #zs room matches 3 run fill 39 201 20 39 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 20 201 20 38 208 39 minecraft:air
execute if score #zs room matches 3 run fill 20 209 20 38 209 39 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 40 39 200 59 minecraft:red_sand
execute if score #zs room matches 4 run fill 20 201 40 20 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 39 201 40 39 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 21 201 59 38 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 21 201 40 38 208 58 minecraft:air
execute if score #zs room matches 4 run fill 21 209 40 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 29 200 38 31 200 39 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 27 200 26 29 200 28 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 28 200 44 29 200 45 minecraft:sandstone
execute if score #zs room matches 5 run fill 24 200 34 26 200 35 minecraft:sandstone
execute if score #zs room matches 5 run fill 34 200 25 38 200 26 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 17 200 22 18 200 24 minecraft:sand
execute if score #zs room matches 5 run fill 24 200 19 25 200 21 minecraft:sandstone
execute if score #zs room matches 5 run fill 36 200 24 38 200 27 minecraft:sand
execute if score #zs room matches 5 run fill 12 200 33 13 200 35 minecraft:sand
execute if score #zs room matches 5 run fill 1 200 30 2 200 32 minecraft:sand
execute if score #zs room matches 5 run fill 0 203 28 0 205 28 minecraft:terracotta
execute if score #zs room matches 5 run fill 0 208 26 0 210 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 0 208 28 0 210 32 minecraft:sandstone
execute if score #zs room matches 5 run fill 17 209 20 17 210 20 minecraft:sandstone
execute if score #zs room matches 5 run fill 12 208 20 15 208 20 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 0 207 20 1 208 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 11 204 20 13 206 20 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 14 201 20 19 201 20 minecraft:sandstone
execute if score #zs room matches 5 run fill 11 209 39 16 210 39 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 5 201 39 8 201 39 minecraft:sandstone
execute if score #zs room matches 5 run fill 20 209 5 20 210 5 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 20 205 14 20 205 15 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 20 201 2 20 204 3 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 20 203 8 20 203 12 minecraft:sandstone
execute if score #zs room matches 5 run fill 20 207 4 20 210 4 minecraft:terracotta
execute if score #zs room matches 5 run fill 39 201 6 39 203 10 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 39 204 1 39 207 3 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 39 203 9 39 205 12 minecraft:sandstone
execute if score #zs room matches 5 run fill 39 202 18 39 203 18 minecraft:sandstone
execute if score #zs room matches 5 run fill 27 203 0 32 205 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 27 204 0 27 205 0 minecraft:sandstone
execute if score #zs room matches 5 run fill 25 203 0 27 204 0 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 22 203 0 23 205 0 minecraft:sandstone
execute if score #zs room matches 5 run fill 39 206 34 39 208 38 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 39 210 28 39 210 32 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 39 201 24 39 203 29 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 39 209 29 39 210 34 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 20 201 53 20 202 53 minecraft:sandstone
execute if score #zs room matches 5 run fill 20 207 48 20 209 49 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 20 203 54 20 205 56 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 20 201 45 20 202 48 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 39 205 41 39 206 46 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 39 208 42 39 208 47 minecraft:terracotta
execute if score #zs room matches 5 run fill 39 204 58 39 206 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 39 206 51 39 208 56 minecraft:sandstone
execute if score #zs room matches 5 run fill 39 209 41 39 210 43 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 39 203 43 39 205 47 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 28 209 59 29 210 59 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 20 203 59 23 203 59 minecraft:terracotta
execute if score #zs room matches 5 run fill 27 203 59 29 204 59 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 21 206 59 25 208 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 23 209 59 27 210 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 38 210 19 minecraft:air
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 39 minecraft:air
execute if score #zs room matches 5 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 40 38 210 58 minecraft:air
execute if score #zs room matches 5 run fill 33 201 7 38 201 8 minecraft:red_sand
execute if score #zs room matches 5 run fill 29 201 10 31 201 11 minecraft:red_sand
execute if score #zs room matches 5 run fill 28 201 11 28 201 12 minecraft:red_sand
execute if score #zs room matches 5 run fill 27 201 12 27 201 12 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 12 31 201 18 minecraft:red_sand
execute if score #zs room matches 5 run fill 30 201 17 30 201 18 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 17 34 201 17 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 18 33 201 18 minecraft:red_sand
execute if score #zs room matches 5 run fill 27 201 21 29 201 22 minecraft:red_sand
execute if score #zs room matches 5 run fill 30 201 22 31 201 22 minecraft:red_sand
execute if score #zs room matches 5 run fill 26 201 23 27 201 23 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 23 32 201 23 minecraft:red_sand
execute if score #zs room matches 5 run fill 26 201 24 26 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 24 32 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill 25 201 25 25 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill 27 201 25 31 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 25 33 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill 21 201 26 21 201 27 minecraft:red_sand
execute if score #zs room matches 5 run fill 19 201 27 20 201 27 minecraft:red_sand
execute if score #zs room matches 5 run fill 22 201 27 22 201 33 minecraft:red_sand
execute if score #zs room matches 5 run fill 18 201 28 19 201 28 minecraft:red_sand
execute if score #zs room matches 5 run fill 18 201 29 18 201 32 minecraft:red_sand
execute if score #zs room matches 5 run fill 17 201 30 17 201 30 minecraft:red_sand
execute if score #zs room matches 5 run fill 4 201 32 8 201 32 minecraft:red_sand
execute if score #zs room matches 5 run fill 19 201 32 19 201 33 minecraft:red_sand
execute if score #zs room matches 5 run fill 3 201 33 3 201 33 minecraft:red_sand
execute if score #zs room matches 5 run fill 9 201 33 9 201 33 minecraft:red_sand
execute if score #zs room matches 5 run fill 20 201 33 21 201 33 minecraft:red_sand
execute if score #zs room matches 5 run fill 2 201 34 2 201 38 minecraft:red_sand
execute if score #zs room matches 5 run fill 10 201 34 10 201 38 minecraft:red_sand
execute if score #zs room matches 5 run fill 21 201 34 21 201 34 minecraft:red_sand
execute if score #zs room matches 5 run fill 22 201 47 22 201 49 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 50 38 201 52 minecraft:red_sand
execute if score #zs room matches 6 run fill 26 201 53 26 201 53 minecraft:red_sand
execute if score #zs room matches 6 run fill 34 201 53 38 201 54 minecraft:red_sand
execute if score #zs room matches 6 run fill 24 201 54 25 201 54 minecraft:red_sand
execute if score #zs room matches 6 run fill 27 201 54 28 201 54 minecraft:red_sand
execute if score #zs room matches 6 run fill 23 201 55 24 201 55 minecraft:red_sand
execute if score #zs room matches 6 run fill 28 201 55 29 201 55 minecraft:red_sand
execute if score #zs room matches 6 run fill 33 201 55 37 201 55 minecraft:red_sand
execute if score #zs room matches 6 run fill 23 201 56 23 201 58 minecraft:red_sand
execute if score #zs room matches 6 run fill 29 201 56 29 201 58 minecraft:red_sand
execute if score #zs room matches 6 run fill 22 201 57 22 201 57 minecraft:red_sand
execute if score #zs room matches 6 run fill 30 201 57 30 201 57 minecraft:red_sand
execute if score #zs room matches 6 run fill 29 201 12 30 201 12 minecraft:sandstone
execute if score #zs room matches 6 run fill 29 202 12 30 202 12 minecraft:red_sand
execute if score #zs room matches 6 run fill 30 201 13 30 201 16 minecraft:sandstone
execute if score #zs room matches 6 run fill 30 202 13 30 202 16 minecraft:red_sand
execute if score #zs room matches 6 run fill 28 201 20 28 201 20 minecraft:sandstone
execute if score #zs room matches 6 run fill 28 202 20 28 202 20 minecraft:red_sand
execute if score #zs room matches 6 run fill 28 201 23 30 201 24 minecraft:sandstone
execute if score #zs room matches 6 run fill 28 202 23 30 202 24 minecraft:red_sand
execute if score #zs room matches 6 run fill 27 201 24 27 201 24 minecraft:sandstone
execute if score #zs room matches 6 run fill 27 202 24 27 202 24 minecraft:red_sand
execute if score #zs room matches 6 run fill 31 201 24 31 201 24 minecraft:sandstone
execute if score #zs room matches 6 run fill 31 202 24 31 202 24 minecraft:red_sand
execute if score #zs room matches 6 run fill 20 201 28 21 201 32 minecraft:sandstone
execute if score #zs room matches 6 run fill 20 202 28 21 202 32 minecraft:red_sand
execute if score #zs room matches 6 run fill 19 201 29 19 201 31 minecraft:sandstone
execute if score #zs room matches 6 run fill 19 202 29 19 202 31 minecraft:red_sand
execute if score #zs room matches 6 run fill 4 201 33 8 201 33 minecraft:sandstone
execute if score #zs room matches 6 run fill 4 202 33 8 202 33 minecraft:red_sand
execute if score #zs room matches 6 run fill 3 201 34 4 201 34 minecraft:sandstone
execute if score #zs room matches 6 run fill 3 202 34 4 202 34 minecraft:red_sand
execute if score #zs room matches 6 run fill 8 201 34 9 201 34 minecraft:sandstone
execute if score #zs room matches 6 run fill 8 202 34 9 202 34 minecraft:red_sand
execute if score #zs room matches 6 run fill 3 201 35 3 201 38 minecraft:sandstone
execute if score #zs room matches 6 run fill 3 202 35 3 202 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 9 201 35 9 201 38 minecraft:sandstone
execute if score #zs room matches 6 run fill 9 202 35 9 202 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 4 201 38 4 201 38 minecraft:sandstone
execute if score #zs room matches 6 run fill 4 202 38 4 202 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 8 201 38 8 201 38 minecraft:sandstone
execute if score #zs room matches 6 run fill 8 202 38 8 202 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 23 201 48 23 201 48 minecraft:sandstone
execute if score #zs room matches 6 run fill 23 202 48 23 202 48 minecraft:red_sand
execute if score #zs room matches 6 run fill 24 201 56 25 201 58 minecraft:sandstone
execute if score #zs room matches 6 run fill 24 202 56 25 202 58 minecraft:red_sand
execute if score #zs room matches 6 run fill 27 201 56 28 201 58 minecraft:sandstone
execute if score #zs room matches 6 run fill 27 202 56 28 202 58 minecraft:red_sand
execute if score #zs room matches 6 run fill 26 201 57 26 201 58 minecraft:sandstone
execute if score #zs room matches 6 run fill 26 202 57 26 202 58 minecraft:red_sand
execute if score #zs room matches 6 run fill 27 201 20 27 201 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 27 202 20 27 202 20 minecraft:red_sand
execute if score #zs room matches 6 run fill 29 201 20 29 201 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 29 202 20 29 202 20 minecraft:red_sand
execute if score #zs room matches 6 run fill 23 201 49 23 201 49 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 23 202 49 23 202 49 minecraft:red_sand
execute if score #zs room matches 6 run fill 23 201 47 23 201 47 minecraft:terracotta
execute if score #zs room matches 6 run fill 23 202 47 23 202 47 minecraft:red_sand
execute if score #zs room matches 6 run fill 28 201 19 28 202 19 minecraft:sandstone
execute if score #zs room matches 6 run fill 28 203 19 28 203 19 minecraft:red_sand
execute if score #zs room matches 6 run fill 5 201 34 7 202 38 minecraft:sandstone
execute if score #zs room matches 6 run fill 5 203 34 7 203 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 4 201 35 4 202 37 minecraft:sandstone
execute if score #zs room matches 6 run fill 4 203 35 4 203 37 minecraft:red_sand
execute if score #zs room matches 6 run fill 8 201 35 8 202 37 minecraft:sandstone
execute if score #zs room matches 6 run fill 8 203 35 8 203 37 minecraft:red_sand
execute if score #zs room matches 6 run fill 24 201 48 24 202 48 minecraft:sandstone
execute if score #zs room matches 6 run fill 24 203 48 24 203 48 minecraft:red_sand
execute if score #zs room matches 6 run fill 27 201 19 27 202 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 27 203 19 27 203 19 minecraft:red_sand
execute if score #zs room matches 6 run fill 29 201 19 29 202 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 29 203 19 29 203 19 minecraft:red_sand
execute if score #zs room matches 6 run fill 24 201 47 24 202 47 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 24 203 47 24 203 47 minecraft:red_sand
execute if score #zs room matches 6 run fill 24 201 49 24 202 49 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 24 203 49 24 203 49 minecraft:red_sand
execute if score #zs room matches 6 run fill 27 201 13 29 203 13 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 27 204 13 29 204 13 minecraft:red_sand
execute if score #zs room matches 6 run fill 25 201 14 26 203 17 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 25 204 14 26 204 17 minecraft:red_sand
execute if score #zs room matches 6 run fill 27 201 16 29 203 18 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 27 204 16 29 204 18 minecraft:red_sand
execute if score #zs room matches 6 run fill 25 201 47 26 203 51 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 25 204 47 26 204 51 minecraft:red_sand
execute if score #zs room matches 6 run fill 27 201 48 29 203 51 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 27 204 48 29 204 51 minecraft:red_sand
execute if score #zs room matches 6 run fill 25 201 13 26 203 13 minecraft:terracotta
execute if score #zs room matches 6 run fill 25 204 13 26 204 13 minecraft:red_sand
execute if score #zs room matches 6 run fill 27 201 14 29 203 15 minecraft:terracotta
execute if score #zs room matches 6 run fill 27 204 14 29 204 15 minecraft:red_sand
execute if score #zs room matches 6 run fill 25 201 18 26 203 18 minecraft:terracotta
execute if score #zs room matches 6 run fill 25 204 18 26 204 18 minecraft:red_sand
execute if score #zs room matches 6 run fill 27 201 47 29 203 47 minecraft:terracotta
execute if score #zs room matches 6 run fill 27 204 47 29 204 47 minecraft:red_sand
execute if score #zs room matches 6 run fill 24 201 8 25 205 9 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 24 206 8 25 206 9 minecraft:red_sand
execute if score #zs room matches 6 run fill 21 201 40 22 205 42 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 21 206 40 22 206 42 minecraft:red_sand
execute if score #zs room matches 6 run fill 1 201 23 2 205 25 minecraft:terracotta
execute if score #zs room matches 6 run fill 1 206 23 2 206 25 minecraft:red_sand
execute if score #zs room matches 6 run fill 34 201 23 35 207 24 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 34 208 23 35 208 24 minecraft:red_sand
execute if score #zs room matches 6 run fill 32 201 53 32 207 54 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 32 208 53 32 208 54 minecraft:red_sand
execute if score #zs room matches 6 run fill 26 201 54 26 207 56 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 26 208 54 26 208 56 minecraft:red_sand
execute if score #zs room matches 6 run fill 33 201 54 33 207 54 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 33 208 54 33 208 54 minecraft:red_sand
execute if score #zs room matches 6 run fill 25 201 55 25 207 55 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 25 208 55 25 208 55 minecraft:red_sand
execute if score #zs room matches 6 run fill 33 201 53 33 207 53 minecraft:terracotta
execute if score #zs room matches 6 run fill 33 208 53 33 208 53 minecraft:red_sand
execute if score #zs room matches 6 run fill 27 201 55 27 207 55 minecraft:terracotta
execute if score #zs room matches 6 run fill 27 208 55 27 208 55 minecraft:red_sand
execute if score #zs room matches 6 positioned 26 201 43 run function rlk:room/prop/sd_palm
execute if score #zs room matches 6 positioned 35 201 5 run function rlk:room/prop/sd_rock
execute if score #zs room matches 6 positioned 10 201 24 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 6 positioned 9 201 29 run function rlk:room/prop/sd_palm
execute if score #zs room matches 6 positioned 30 201 48 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 6 positioned 21 201 13 run function rlk:room/prop/sd_pots
execute if score #zs room matches 6 positioned 31 201 37 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 6 positioned 26 205 17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 19 201 23 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 16 201 22 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 30 201 34 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 38 202 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 18 201 33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 36 202 54 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 10 201 30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 25 201 27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 4 204 37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 29 205 49 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 22 201 52 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 9 201 24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 14 201 23 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 6 204 34 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 33 201 26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 12 201 23 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 29 201 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 33 201 28 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 18 202 30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 11 201 22 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 10 201 27 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 26 201 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 30 203 16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 run setblock 2 207 24 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 21 207 40 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 21 207 41 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 22 207 42 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 25 207 9 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 33 209 53 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 34 209 24 minecraft:dead_bush keep
return 7
