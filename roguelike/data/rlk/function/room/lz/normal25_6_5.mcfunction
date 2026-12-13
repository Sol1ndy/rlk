# 구역 건설 (normal25_6, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:red_sand
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 19 39 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 0 39 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 39 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:red_sand
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 40 201 -19 58 208 -1 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -19 58 209 -1 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 0 59 200 19 minecraft:red_sand
execute if score #zs room matches 4 run fill 59 201 0 59 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 40 201 19 58 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 40 201 0 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 40 209 0 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 57 200 -1 58 200 0 minecraft:sand
execute if score #zs room matches 5 run fill 54 200 1 56 200 3 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 48 200 -11 51 200 -10 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 43 200 -2 46 200 1 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 46 200 5 48 200 7 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 20 206 -7 20 206 -2 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 20 207 -3 20 210 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 20 204 -19 20 206 -14 minecraft:terracotta
execute if score #zs room matches 5 run fill 20 208 -5 20 210 -5 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 20 202 -6 20 204 -3 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 33 206 -20 35 208 -20 minecraft:terracotta
execute if score #zs room matches 5 run fill 22 206 -20 26 209 -20 minecraft:sandstone
execute if score #zs room matches 5 run fill 29 203 -20 31 203 -20 minecraft:sandstone
execute if score #zs room matches 5 run fill 20 205 2 20 206 5 minecraft:sandstone
execute if score #zs room matches 5 run fill 20 206 17 20 207 19 minecraft:sandstone
execute if score #zs room matches 5 run fill 20 202 14 20 204 17 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 20 209 9 20 210 12 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 25 206 19 26 208 19 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 29 202 19 32 204 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 30 207 19 35 210 19 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 59 207 -9 59 207 -7 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 59 206 -2 59 207 -2 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 59 203 -11 59 203 -11 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 59 202 -11 59 203 -11 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 46 204 -20 48 205 -20 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 51 207 -20 54 208 -20 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 52 202 -20 55 205 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 59 209 6 59 209 11 minecraft:sandstone
execute if score #zs room matches 5 run fill 59 202 1 59 204 6 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 59 207 1 59 210 6 minecraft:sandstone
execute if score #zs room matches 5 run fill 59 207 16 59 210 17 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 59 207 14 59 207 14 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 59 206 10 59 209 10 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 40 203 19 40 203 19 minecraft:terracotta
execute if score #zs room matches 5 run fill 46 210 19 47 210 19 minecraft:sandstone
execute if score #zs room matches 5 run fill 51 201 19 52 202 19 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 50 207 19 53 207 19 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 41 210 19 44 210 19 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 19 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 18 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -19 58 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 18 minecraft:air
execute if score #zs room matches 5 run fill 41 201 -19 42 201 -19 minecraft:red_sand
execute if score #zs room matches 5 run fill 46 201 -19 47 201 -19 minecraft:red_sand
execute if score #zs room matches 5 run fill 41 201 -18 41 201 -15 minecraft:red_sand
execute if score #zs room matches 5 run fill 47 201 -18 47 201 -15 minecraft:red_sand
execute if score #zs room matches 5 run fill 40 201 -17 40 201 -17 minecraft:red_sand
execute if score #zs room matches 5 run fill 42 201 -15 42 201 -14 minecraft:red_sand
execute if score #zs room matches 5 run fill 46 201 -15 46 201 -14 minecraft:red_sand
execute if score #zs room matches 5 run fill 43 201 -14 45 201 -14 minecraft:red_sand
execute if score #zs room matches 5 run fill 44 201 -13 44 201 -13 minecraft:red_sand
execute if score #zs room matches 5 run fill 24 201 -12 26 201 -12 minecraft:red_sand
execute if score #zs room matches 5 run fill 27 201 -11 31 201 -11 minecraft:red_sand
execute if score #zs room matches 5 run fill 29 201 -10 33 201 -10 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 -9 34 201 -9 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 -8 34 201 -8 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 -7 35 201 -7 minecraft:red_sand
execute if score #zs room matches 5 run fill 48 201 -7 51 201 -7 minecraft:red_sand
execute if score #zs room matches 5 run fill 34 201 -6 35 201 -4 minecraft:red_sand
execute if score #zs room matches 5 run fill 47 201 -6 48 201 -6 minecraft:red_sand
execute if score #zs room matches 5 run fill 50 201 -6 50 201 -4 minecraft:red_sand
execute if score #zs room matches 5 run fill 23 201 -5 24 201 -3 minecraft:red_sand
execute if score #zs room matches 5 run fill 46 201 -5 47 201 -4 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 -4 33 201 -4 minecraft:red_sand
execute if score #zs room matches 5 run fill 25 201 -3 25 201 0 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 -3 32 201 0 minecraft:red_sand
execute if score #zs room matches 5 run fill 48 201 -3 48 201 1 minecraft:red_sand
execute if score #zs room matches 5 run fill 54 201 -3 54 201 -1 minecraft:red_sand
execute if score #zs room matches 5 run fill 24 201 -2 24 201 -1 minecraft:red_sand
execute if score #zs room matches 5 run fill 26 201 -2 26 201 0 minecraft:red_sand
execute if score #zs room matches 5 run fill 27 201 -1 27 201 1 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 -1 31 201 1 minecraft:red_sand
execute if score #zs room matches 5 run fill 53 201 -1 53 201 0 minecraft:red_sand
execute if score #zs room matches 5 run fill 28 201 0 30 201 1 minecraft:red_sand
execute if score #zs room matches 5 run fill 52 201 0 52 201 1 minecraft:red_sand
execute if score #zs room matches 5 run fill 49 201 1 51 201 1 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 5 35 201 5 minecraft:red_sand
execute if score #zs room matches 5 run fill 28 201 11 29 201 12 minecraft:red_sand
execute if score #zs room matches 5 run fill 30 201 12 30 201 14 minecraft:red_sand
execute if score #zs room matches 5 run fill 28 201 13 28 201 14 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 13 31 201 17 minecraft:red_sand
execute if score #zs room matches 5 run fill 37 201 14 44 201 15 minecraft:red_sand
execute if score #zs room matches 5 run fill 23 201 15 27 201 15 minecraft:red_sand
execute if score #zs room matches 5 run fill 36 201 15 36 201 16 minecraft:red_sand
execute if score #zs room matches 5 run fill 45 201 15 45 201 18 minecraft:red_sand
execute if score #zs room matches 5 run fill 23 201 16 24 201 17 minecraft:red_sand
execute if score #zs room matches 5 run fill 30 201 16 30 201 18 minecraft:red_sand
execute if score #zs room matches 5 run fill 35 201 16 35 201 18 minecraft:red_sand
execute if score #zs room matches 5 run fill 40 201 16 44 201 16 minecraft:red_sand
execute if score #zs room matches 5 run fill 46 201 16 46 201 18 minecraft:red_sand
execute if score #zs room matches 5 run fill 34 201 17 34 201 18 minecraft:red_sand
execute if score #zs room matches 5 run fill 41 201 17 44 201 18 minecraft:red_sand
execute if score #zs room matches 5 run fill 24 201 18 26 201 18 minecraft:red_sand
execute if score #zs room matches 5 run fill 28 201 18 29 201 18 minecraft:red_sand
execute if score #zs room matches 5 run fill 43 201 -19 45 201 -15 minecraft:sandstone
execute if score #zs room matches 5 run fill 43 202 -19 45 202 -15 minecraft:red_sand
execute if score #zs room matches 5 run fill 42 201 -18 42 201 -16 minecraft:sandstone
execute if score #zs room matches 5 run fill 42 202 -18 42 202 -16 minecraft:red_sand
execute if score #zs room matches 5 run fill 46 201 -18 46 201 -16 minecraft:sandstone
execute if score #zs room matches 5 run fill 46 202 -18 46 202 -16 minecraft:red_sand
execute if score #zs room matches 5 run fill 25 201 -11 26 201 -11 minecraft:sandstone
execute if score #zs room matches 5 run fill 25 202 -11 26 202 -11 minecraft:red_sand
execute if score #zs room matches 5 run fill 29 201 -9 30 201 -1 minecraft:sandstone
execute if score #zs room matches 5 run fill 29 202 -9 30 202 -1 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 -8 31 201 -7 minecraft:sandstone
execute if score #zs room matches 5 run fill 31 202 -8 31 202 -7 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 -7 32 201 -7 minecraft:sandstone
execute if score #zs room matches 6 run fill 32 202 -7 32 202 -7 minecraft:red_sand
execute if score #zs room matches 6 run fill 33 201 -6 33 201 -5 minecraft:sandstone
execute if score #zs room matches 6 run fill 33 202 -6 33 202 -5 minecraft:red_sand
execute if score #zs room matches 6 run fill 49 201 -6 49 201 0 minecraft:sandstone
execute if score #zs room matches 6 run fill 49 202 -6 49 202 0 minecraft:red_sand
execute if score #zs room matches 6 run fill 51 201 -6 51 201 0 minecraft:sandstone
execute if score #zs room matches 6 run fill 51 202 -6 51 202 0 minecraft:red_sand
execute if score #zs room matches 6 run fill 25 201 -5 28 201 -4 minecraft:sandstone
execute if score #zs room matches 6 run fill 25 202 -5 28 202 -4 minecraft:red_sand
execute if score #zs room matches 6 run fill 48 201 -5 48 201 -4 minecraft:sandstone
execute if score #zs room matches 6 run fill 48 202 -5 48 202 -4 minecraft:red_sand
execute if score #zs room matches 6 run fill 31 201 -4 32 201 -4 minecraft:sandstone
execute if score #zs room matches 6 run fill 31 202 -4 32 202 -4 minecraft:red_sand
execute if score #zs room matches 6 run fill 26 201 -3 28 201 -3 minecraft:sandstone
execute if score #zs room matches 6 run fill 26 202 -3 28 202 -3 minecraft:red_sand
execute if score #zs room matches 6 run fill 31 201 -3 31 201 -2 minecraft:sandstone
execute if score #zs room matches 6 run fill 31 202 -3 31 202 -2 minecraft:red_sand
execute if score #zs room matches 6 run fill 50 201 -3 50 201 0 minecraft:sandstone
execute if score #zs room matches 6 run fill 50 202 -3 50 202 0 minecraft:red_sand
execute if score #zs room matches 6 run fill 52 201 -3 53 201 -2 minecraft:sandstone
execute if score #zs room matches 6 run fill 52 202 -3 53 202 -2 minecraft:red_sand
execute if score #zs room matches 6 run fill 27 201 -2 28 201 -2 minecraft:sandstone
execute if score #zs room matches 6 run fill 27 202 -2 28 202 -2 minecraft:red_sand
execute if score #zs room matches 6 run fill 28 201 -1 28 201 -1 minecraft:sandstone
execute if score #zs room matches 6 run fill 28 202 -1 28 202 -1 minecraft:red_sand
execute if score #zs room matches 6 run fill 52 201 -1 52 201 -1 minecraft:sandstone
execute if score #zs room matches 6 run fill 52 202 -1 52 202 -1 minecraft:red_sand
execute if score #zs room matches 6 run fill 34 201 6 34 201 6 minecraft:sandstone
execute if score #zs room matches 6 run fill 34 202 6 34 202 6 minecraft:red_sand
execute if score #zs room matches 6 run fill 29 201 13 29 201 17 minecraft:sandstone
execute if score #zs room matches 6 run fill 29 202 13 29 202 17 minecraft:red_sand
execute if score #zs room matches 6 run fill 28 201 15 28 201 17 minecraft:sandstone
execute if score #zs room matches 6 run fill 28 202 15 28 202 17 minecraft:red_sand
execute if score #zs room matches 6 run fill 30 201 15 30 201 15 minecraft:sandstone
execute if score #zs room matches 6 run fill 30 202 15 30 202 15 minecraft:red_sand
execute if score #zs room matches 6 run fill 25 201 16 27 201 17 minecraft:sandstone
execute if score #zs room matches 6 run fill 25 202 16 27 202 17 minecraft:red_sand
execute if score #zs room matches 6 run fill 37 201 16 39 201 18 minecraft:sandstone
execute if score #zs room matches 6 run fill 37 202 16 39 202 18 minecraft:red_sand
execute if score #zs room matches 6 run fill 36 201 17 36 201 18 minecraft:sandstone
execute if score #zs room matches 6 run fill 36 202 17 36 202 18 minecraft:red_sand
execute if score #zs room matches 6 run fill 40 201 17 40 201 18 minecraft:sandstone
execute if score #zs room matches 6 run fill 40 202 17 40 202 18 minecraft:red_sand
execute if score #zs room matches 6 run fill 27 201 18 27 201 18 minecraft:sandstone
execute if score #zs room matches 6 run fill 27 202 18 27 202 18 minecraft:red_sand
execute if score #zs room matches 6 run fill 24 201 -11 24 201 -11 minecraft:terracotta
execute if score #zs room matches 6 run fill 24 202 -11 24 202 -11 minecraft:red_sand
execute if score #zs room matches 6 run fill 33 201 6 33 201 6 minecraft:terracotta
execute if score #zs room matches 6 run fill 33 202 6 33 202 6 minecraft:red_sand
execute if score #zs room matches 6 run fill 35 201 6 35 201 6 minecraft:terracotta
execute if score #zs room matches 6 run fill 35 202 6 35 202 6 minecraft:red_sand
execute if score #zs room matches 6 run fill 52 201 -10 58 202 -9 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 52 203 -10 58 203 -9 minecraft:red_sand
execute if score #zs room matches 6 run fill 23 201 -8 26 202 -6 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 23 203 -8 26 203 -6 minecraft:red_sand
execute if score #zs room matches 6 run fill 52 201 -8 56 202 -7 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 52 203 -8 56 203 -7 minecraft:red_sand
execute if score #zs room matches 6 run fill 27 201 -6 28 202 -6 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 27 203 -6 28 203 -6 minecraft:red_sand
execute if score #zs room matches 6 run fill 54 201 -6 56 202 -5 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 54 203 -6 56 203 -5 minecraft:red_sand
execute if score #zs room matches 6 run fill 52 201 -4 53 202 -4 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 52 203 -4 53 203 -4 minecraft:red_sand
execute if score #zs room matches 6 run fill 57 201 -4 58 202 -4 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 57 203 -4 58 203 -4 minecraft:red_sand
execute if score #zs room matches 6 run fill 33 201 8 37 202 10 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 33 203 8 37 203 10 minecraft:red_sand
execute if score #zs room matches 6 run fill 23 201 -10 28 202 -9 minecraft:terracotta
execute if score #zs room matches 6 run fill 23 203 -10 28 203 -9 minecraft:red_sand
execute if score #zs room matches 6 run fill 27 201 -8 28 202 -7 minecraft:terracotta
execute if score #zs room matches 6 run fill 27 203 -8 28 203 -7 minecraft:red_sand
execute if score #zs room matches 6 run fill 57 201 -8 58 202 -5 minecraft:terracotta
execute if score #zs room matches 6 run fill 57 203 -8 58 203 -5 minecraft:red_sand
execute if score #zs room matches 6 run fill 52 201 -6 53 202 -5 minecraft:terracotta
execute if score #zs room matches 6 run fill 52 203 -6 53 203 -5 minecraft:red_sand
execute if score #zs room matches 6 run fill 54 201 -4 56 202 -4 minecraft:terracotta
execute if score #zs room matches 6 run fill 54 203 -4 56 203 -4 minecraft:red_sand
execute if score #zs room matches 6 run fill 33 201 7 37 202 7 minecraft:terracotta
execute if score #zs room matches 6 run fill 33 203 7 37 203 7 minecraft:red_sand
execute if score #zs room matches 6 run fill 44 201 -7 44 207 -6 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 44 208 -7 44 208 -6 minecraft:red_sand
execute if score #zs room matches 6 run fill 31 201 -6 32 207 -5 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 31 208 -6 32 208 -5 minecraft:red_sand
execute if score #zs room matches 6 run fill 29 201 5 29 207 5 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 29 208 5 29 208 5 minecraft:red_sand
execute if score #zs room matches 6 run fill 30 201 6 30 207 6 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 30 208 6 30 208 6 minecraft:red_sand
execute if score #zs room matches 6 run fill 51 201 14 51 207 15 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 51 208 14 51 208 15 minecraft:red_sand
execute if score #zs room matches 6 run fill 49 201 16 50 207 16 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 49 208 16 50 208 16 minecraft:red_sand
execute if score #zs room matches 6 run fill 45 201 -8 46 207 -7 minecraft:terracotta
execute if score #zs room matches 6 run fill 45 208 -8 46 208 -7 minecraft:red_sand
execute if score #zs room matches 6 run fill 45 201 -6 45 207 -6 minecraft:terracotta
execute if score #zs room matches 6 run fill 45 208 -6 45 208 -6 minecraft:red_sand
execute if score #zs room matches 6 run fill 30 201 4 31 207 5 minecraft:terracotta
execute if score #zs room matches 6 run fill 30 208 4 31 208 5 minecraft:red_sand
execute if score #zs room matches 6 run fill 29 201 6 29 207 6 minecraft:terracotta
execute if score #zs room matches 6 run fill 29 208 6 29 208 6 minecraft:red_sand
execute if score #zs room matches 6 run fill 50 201 14 50 207 15 minecraft:terracotta
execute if score #zs room matches 6 run fill 50 208 14 50 208 15 minecraft:red_sand
execute if score #zs room matches 6 run fill 49 201 15 49 207 15 minecraft:terracotta
execute if score #zs room matches 6 run fill 49 208 15 49 208 15 minecraft:red_sand
execute if score #zs room matches 6 positioned 21 201 9 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 6 positioned 38 201 -6 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 6 positioned 39 201 -15 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 6 positioned 40 201 7 run function rlk:room/prop/sd_rock
execute if score #zs room matches 6 positioned 53 201 13 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 6 positioned 47 201 6 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 6 positioned 49 201 -19 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned 21 201 0 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 6 positioned 38 201 -11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 26 203 16 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 51 201 2 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 36 204 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 35 204 9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 34 201 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 33 201 12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 40 201 -14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 33 204 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 50 201 -11 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 37 202 15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 34 201 11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 43 202 17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 58 201 2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 43 201 9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 34 201 -12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 57 201 13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 31 201 10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 35 201 -14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 52 203 -3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 30 202 0 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 40 201 -11 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 39 203 16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 24 201 11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 27 201 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 run setblock 29 209 5 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 30 209 4 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 31 209 -6 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 31 209 -5 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 31 209 4 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 44 209 -6 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 45 209 -7 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 49 209 16 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 50 209 15 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 50 209 16 minecraft:dead_bush keep
return 7
