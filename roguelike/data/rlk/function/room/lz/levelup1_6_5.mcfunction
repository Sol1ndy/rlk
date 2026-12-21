# 구역 건설 (levelup1_6, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 40 19 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 40 0 214 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 40 19 214 40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 59 19 214 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 41 19 213 58 minecraft:air
execute if score #zs room matches 1 run fill 1 214 41 19 214 58 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 20 20 214 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 39 201 20 39 214 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 20 38 214 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 21 38 213 39 minecraft:air
execute if score #zs room matches 1 run fill 21 214 21 38 214 39 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 20 200 40 39 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 59 39 214 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 20 201 40 39 213 58 minecraft:air
execute if score #zs room matches 1 run fill 20 214 40 39 214 58 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill 59 201 40 59 214 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 40 58 214 40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 59 58 214 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 41 58 213 58 minecraft:air
execute if score #zs room matches 1 run fill 40 214 41 58 214 58 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 35 205 51 39 205 54 minecraft:sand
execute if score #zs room matches 1 run fill 14 205 56 18 205 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 205 54 3 205 57 minecraft:sand
execute if score #zs room matches 1 run fill 2 205 55 4 205 56 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 4 205 45 5 205 48 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 205 49 4 205 52 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 11 205 53 14 205 56 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 205 50 22 205 51 minecraft:sand
execute if score #zs room matches 1 run fill 32 205 50 33 205 51 minecraft:sand
execute if score #zs room matches 1 run fill 44 205 47 48 205 48 minecraft:sand
execute if score #zs room matches 1 run fill 0 210 44 0 213 48 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 0 209 40 0 211 44 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 0 215 57 0 215 57 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 11 203 40 14 205 40 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 17 214 40 17 215 40 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 16 205 40 16 205 40 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 11 212 40 11 214 40 minecraft:sandstone
execute if score #zs room matches 1 run fill 2 213 59 3 215 59 minecraft:terracotta
execute if score #zs room matches 1 run fill 14 215 59 18 215 59 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 4 205 59 9 208 59 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 14 203 59 19 206 59 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 20 213 27 20 215 28 minecraft:terracotta
execute if score #zs room matches 1 run fill 20 201 23 20 203 28 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 20 212 23 20 215 25 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 20 205 38 20 205 39 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 39 208 31 39 208 36 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 39 214 29 39 215 32 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 39 210 30 39 211 34 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 39 213 25 39 215 26 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 39 210 21 39 210 22 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 21 202 20 25 204 20 minecraft:sandstone
execute if score #zs room matches 1 run fill 30 202 20 33 205 20 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 34 207 20 39 208 20 minecraft:terracotta
execute if score #zs room matches 1 run fill 21 212 20 21 215 20 minecraft:sandstone
execute if score #zs room matches 1 run fill 32 201 20 35 203 20 minecraft:sandstone
execute if score #zs room matches 1 run fill 36 204 20 39 206 20 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 32 203 59 36 206 59 minecraft:sandstone
execute if score #zs room matches 1 run fill 31 204 59 35 205 59 minecraft:sandstone
execute if score #zs room matches 1 run fill 29 208 59 32 209 59 minecraft:sandstone
execute if score #zs room matches 1 run fill 59 208 54 59 208 54 minecraft:terracotta
execute if score #zs room matches 1 run fill 59 206 44 59 209 49 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 59 203 40 59 205 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 59 214 55 59 215 59 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 52 206 40 56 209 40 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 42 204 40 44 206 40 minecraft:terracotta
execute if score #zs room matches 1 run fill 47 208 40 47 211 40 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 52 207 59 55 210 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 52 208 59 55 209 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 50 215 59 54 215 59 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 0 215 40 0 215 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 215 40 19 215 40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 215 59 19 215 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 215 41 19 215 58 minecraft:air
execute if score #zs room matches 1 run fill 20 215 20 20 215 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 39 215 20 39 215 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 215 20 38 215 20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 215 21 38 215 39 minecraft:air
execute if score #zs room matches 1 run fill 20 215 59 39 215 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 20 215 40 39 215 58 minecraft:air
execute if score #zs room matches 1 run fill 59 215 40 59 215 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 215 40 58 215 40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 215 59 58 215 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 215 41 58 215 58 minecraft:air
execute if score #zs room matches 1 run fill 21 201 21 38 204 22 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 205 21 38 205 22 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 23 23 204 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 205 23 23 205 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 23 38 204 35 minecraft:sandstone
execute if score #zs room matches 1 run fill 34 205 23 38 205 35 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 26 33 204 31 minecraft:sandstone
execute if score #zs room matches 1 run fill 32 205 26 33 205 31 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 29 31 204 34 minecraft:sandstone
execute if score #zs room matches 1 run fill 24 205 29 31 205 34 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 32 32 204 32 minecraft:sandstone
execute if score #zs room matches 1 run fill 32 205 32 32 205 32 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 35 30 204 36 minecraft:sandstone
execute if score #zs room matches 1 run fill 24 205 35 30 205 36 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 37 29 204 37 minecraft:sandstone
execute if score #zs room matches 1 run fill 24 205 37 29 205 37 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 38 27 204 38 minecraft:sandstone
execute if score #zs room matches 1 run fill 24 205 38 27 205 38 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 39 26 204 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 24 205 39 26 205 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 40 20 204 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 205 40 20 205 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 13 201 41 19 204 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 13 205 41 19 205 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 41 58 204 42 minecraft:sandstone
execute if score #zs room matches 1 run fill 41 205 41 58 205 42 minecraft:red_sand
execute if score #zs room matches 1 run fill 40 201 42 40 204 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 40 205 42 40 205 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 43 6 204 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 5 205 43 6 205 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 39 201 43 39 204 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 39 205 43 39 205 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 43 55 204 43 minecraft:sandstone
execute if score #zs room matches 1 run fill 41 205 43 55 205 43 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 44 4 204 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 205 44 4 205 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 38 201 44 38 204 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 38 205 44 38 205 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 44 53 204 46 minecraft:sandstone
execute if score #zs room matches 1 run fill 41 205 44 53 205 46 minecraft:red_sand
execute if score #zs room matches 1 run fill 7 201 45 8 204 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 7 205 45 8 205 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 45 12 204 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 12 205 45 12 205 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 45 37 204 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 34 205 45 37 205 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 46 11 204 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 9 205 46 11 205 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 46 33 204 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 27 205 46 33 205 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 47 52 204 54 minecraft:sandstone
execute if score #zs room matches 1 run fill 41 205 47 52 205 54 minecraft:red_sand
execute if score #zs room matches 1 run fill 53 201 51 58 204 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 53 205 51 58 205 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 55 43 204 55 minecraft:sandstone
execute if score #zs room matches 1 run fill 41 205 55 43 205 55 minecraft:red_sand
execute if score #zs room matches 1 run fill 50 201 55 52 204 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 50 205 55 52 205 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 23 33 205 25 minecraft:sandstone
execute if score #zs room matches 1 run fill 33 206 23 33 206 25 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 32 33 205 35 minecraft:sandstone
execute if score #zs room matches 1 run fill 33 206 32 33 206 35 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 33 32 205 34 minecraft:sandstone
execute if score #zs room matches 1 run fill 32 206 33 32 206 34 minecraft:red_sand
execute if score #zs room matches 1 run fill 31 201 35 31 205 41 minecraft:sandstone
execute if score #zs room matches 1 run fill 31 206 35 31 206 41 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 36 38 205 36 minecraft:sandstone
execute if score #zs room matches 1 run fill 34 206 36 38 206 36 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 37 30 205 40 minecraft:sandstone
execute if score #zs room matches 1 run fill 30 206 37 30 206 40 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 38 29 205 39 minecraft:sandstone
execute if score #zs room matches 1 run fill 28 206 38 29 206 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 39 27 205 45 minecraft:sandstone
execute if score #zs room matches 1 run fill 27 206 39 27 206 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 39 201 40 39 205 42 minecraft:sandstone
execute if score #zs room matches 1 run fill 39 206 40 39 206 42 minecraft:red_sand
execute if score #zs room matches 1 run fill 7 201 41 7 205 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 7 206 41 7 206 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 41 12 205 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 12 206 41 12 206 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 41 32 205 45 minecraft:sandstone
execute if score #zs room matches 1 run fill 32 206 41 32 206 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 38 201 41 38 205 43 minecraft:sandstone
execute if score #zs room matches 1 run fill 38 206 41 38 206 43 minecraft:red_sand
execute if score #zs room matches 1 run fill 40 201 41 40 205 41 minecraft:sandstone
execute if score #zs room matches 1 run fill 40 206 41 40 206 41 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 42 6 205 42 minecraft:sandstone
execute if score #zs room matches 1 run fill 4 206 42 6 206 42 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 42 33 205 45 minecraft:sandstone
execute if score #zs room matches 1 run fill 33 206 42 33 206 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 37 201 42 37 205 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 37 206 42 37 206 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 43 4 205 43 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 206 43 4 206 43 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 43 36 205 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 34 206 43 36 206 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 44 11 205 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 8 206 44 11 206 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 45 11 205 45 minecraft:sandstone
execute if score #zs room matches 1 run fill 9 206 45 11 206 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 45 31 205 45 minecraft:sandstone
execute if score #zs room matches 1 run fill 28 206 45 31 206 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 54 201 46 55 205 46 minecraft:sandstone
execute if score #zs room matches 1 run fill 54 206 46 55 206 46 minecraft:red_sand
execute if score #zs room matches 1 run fill 53 201 47 54 205 50 minecraft:sandstone
execute if score #zs room matches 1 run fill 53 206 47 54 206 50 minecraft:red_sand
execute if score #zs room matches 1 run fill 55 201 50 58 205 50 minecraft:sandstone
execute if score #zs room matches 1 run fill 55 206 50 58 206 50 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 56 41 205 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 41 206 56 41 206 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 24 32 206 24 minecraft:sandstone
execute if score #zs room matches 1 run fill 32 207 24 32 207 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 35 32 206 40 minecraft:sandstone
execute if score #zs room matches 1 run fill 32 207 35 32 207 40 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 36 33 206 41 minecraft:sandstone
execute if score #zs room matches 1 run fill 33 207 36 33 207 41 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 37 38 206 37 minecraft:sandstone
execute if score #zs room matches 1 run fill 34 207 37 38 207 37 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 38 34 206 42 minecraft:sandstone
execute if score #zs room matches 1 run fill 34 207 38 34 207 42 minecraft:red_sand
execute if score #zs room matches 1 run fill 38 201 38 38 206 40 minecraft:sandstone
execute if score #zs room matches 1 run fill 38 207 38 38 207 40 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 39 37 206 41 minecraft:sandstone
execute if score #zs room matches 1 run fill 35 207 39 37 207 41 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 40 29 206 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 28 207 40 29 207 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 41 2 206 42 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 207 41 2 207 42 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 41 11 206 43 minecraft:sandstone
execute if score #zs room matches 1 run fill 8 207 41 11 207 43 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 41 30 206 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 30 207 41 30 207 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 42 3 206 42 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 207 42 3 207 42 minecraft:red_sand
execute if score #zs room matches 1 run fill 31 201 42 31 206 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 31 207 42 31 207 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 42 36 206 42 minecraft:sandstone
execute if score #zs room matches 1 run fill 35 207 42 36 207 42 minecraft:red_sand
execute if score #zs room matches 1 run fill 55 201 47 55 206 49 minecraft:sandstone
execute if score #zs room matches 1 run fill 55 207 47 55 207 49 minecraft:red_sand
execute if score #zs room matches 1 run fill 56 201 48 58 206 49 minecraft:sandstone
execute if score #zs room matches 1 run fill 56 207 48 58 207 49 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 57 42 206 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 42 207 57 42 207 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 23 32 206 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 32 207 23 32 207 23 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 25 32 206 25 minecraft:terracotta
execute if score #zs room matches 1 run fill 32 207 25 32 207 25 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 56 42 206 56 minecraft:terracotta
execute if score #zs room matches 1 run fill 42 207 56 42 207 56 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 38 37 207 38 minecraft:sandstone
execute if score #zs room matches 1 run fill 35 208 38 37 208 38 minecraft:red_sand
execute if score #zs room matches 1 run fill 43 201 57 43 207 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 43 208 57 43 208 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 23 31 207 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 24 208 23 31 208 23 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 24 29 207 25 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 24 208 24 29 208 25 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 26 29 207 28 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 27 208 26 29 208 28 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 28 31 207 28 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 30 208 28 31 208 28 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 24 31 207 27 minecraft:terracotta
execute if score #zs room matches 1 run fill 30 208 24 31 208 27 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 26 26 207 28 minecraft:terracotta
execute if score #zs room matches 1 run fill 24 208 26 26 208 28 minecraft:red_sand
execute if score #zs room matches 1 run fill 43 201 56 43 207 56 minecraft:terracotta
execute if score #zs room matches 1 run fill 43 208 56 43 208 56 minecraft:red_sand
execute if score #zs room matches 1 run fill 44 201 55 44 208 55 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 44 209 55 44 209 55 minecraft:red_sand
execute if score #zs room matches 1 run fill 48 201 55 49 208 58 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 48 209 55 49 209 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 44 201 58 47 208 58 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 44 209 58 47 209 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 45 201 55 47 208 57 minecraft:terracotta
execute if score #zs room matches 1 run fill 45 209 55 47 209 57 minecraft:red_sand
execute if score #zs room matches 1 run fill 44 201 56 44 208 57 minecraft:terracotta
execute if score #zs room matches 1 run fill 44 209 56 44 209 57 minecraft:red_sand
execute if score #zs room matches 1 run fill 54 201 44 55 211 45 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 54 212 44 55 212 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 41 6 212 41 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 3 213 41 6 213 41 minecraft:red_sand
execute if score #zs room matches 1 run fill 57 201 43 58 212 47 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 57 213 43 58 213 47 minecraft:red_sand
execute if score #zs room matches 1 run fill 56 201 44 56 212 47 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 56 213 44 56 213 47 minecraft:red_sand
execute if score #zs room matches 1 run fill 56 201 43 56 212 43 minecraft:terracotta
execute if score #zs room matches 1 run fill 56 213 43 56 213 43 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 186 39 25 199 45 minecraft:sandstone
execute if score #zs room matches 1 run fill 14 186 40 18 199 46 minecraft:sandstone
execute if score #zs room matches 1 run fill 46 186 40 51 199 49 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 186 47 25 199 51 minecraft:sandstone
execute if score #zs room matches 1 run fill 14 186 48 18 199 59 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 186 53 25 199 59 minecraft:sandstone
execute if score #zs room matches 1 run fill 22 186 40 24 186 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 22 187 40 24 188 44 minecraft:sand
execute if score #zs room matches 1 run fill 22 189 40 24 206 44 minecraft:air
execute if score #zs room matches 1 run fill 15 186 41 17 186 45 minecraft:sandstone
execute if score #zs room matches 1 run fill 15 187 41 17 188 45 minecraft:sand
execute if score #zs room matches 1 run fill 15 189 41 17 206 45 minecraft:air
execute if score #zs room matches 1 run fill 47 186 41 50 186 48 minecraft:sandstone
execute if score #zs room matches 1 run fill 47 187 41 50 188 48 minecraft:sand
execute if score #zs room matches 1 run fill 47 189 41 50 206 48 minecraft:air
execute if score #zs room matches 1 run fill 22 186 48 24 186 50 minecraft:sandstone
execute if score #zs room matches 1 run fill 22 187 48 24 188 50 minecraft:sand
execute if score #zs room matches 1 run fill 22 189 48 24 206 50 minecraft:air
execute if score #zs room matches 1 run fill 15 186 49 17 186 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 15 187 49 17 188 58 minecraft:sand
execute if score #zs room matches 1 run fill 15 189 49 17 206 58 minecraft:air
execute if score #zs room matches 1 run fill 22 186 54 24 186 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 22 187 54 24 188 58 minecraft:sand
execute if score #zs room matches 2 run fill 22 189 54 24 206 58 minecraft:air
execute if score #zs room matches 3 positioned 14 206 53 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 4 positioned 50 206 52 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned 28 206 34 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 6 positioned 12 206 48 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 7 positioned 32 208 39 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned 55 206 52 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 9 positioned 33 206 58 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 10 positioned 21 206 35 run function rlk:room/prop/sd_pots
execute if score #zs room matches 11 positioned 37 206 52 run function rlk:room/prop/sd_rock
execute if score #zs room matches 12 positioned 43 206 49 run function rlk:room/prop/sd_dry
execute if score #zs room matches 13 positioned 43 209 56 run function rlk:room/prop/sd_dry
execute if score #zs room matches 14 positioned 43 206 47 run function rlk:room/prop/sd_bush
execute if score #zs room matches 15 positioned 53 206 58 run function rlk:room/prop/sd_dry
execute if score #zs room matches 16 positioned 26 206 50 run function rlk:room/prop/sd_dry
execute if score #zs room matches 17 positioned 26 206 50 run function rlk:room/prop/sd_bush
execute if score #zs room matches 18 positioned 31 206 31 run function rlk:room/prop/sd_bush
execute if score #zs room matches 18 positioned 53 206 43 run function rlk:room/prop/sd_dry
execute if score #zs room matches 18 positioned 52 206 41 run function rlk:room/prop/sd_dry
execute if score #zs room matches 18 positioned 38 206 32 run function rlk:room/prop/sd_bush
execute if score #zs room matches 18 positioned 55 206 56 run function rlk:room/prop/sd_bush
execute if score #zs room matches 18 positioned 28 206 22 run function rlk:room/prop/sd_dry
execute if score #zs room matches 18 positioned 27 206 31 run function rlk:room/prop/sd_bush
execute if score #zs room matches 18 positioned 51 206 48 run function rlk:room/prop/sd_dry
execute if score #zs room matches 18 positioned 46 210 55 run function rlk:room/prop/sd_dry
execute if score #zs room matches 18 positioned 47 206 42 run function rlk:room/prop/sd_dry
execute if score #zs room matches 18 positioned 36 206 24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 18 positioned 31 208 42 run function rlk:room/prop/sd_bush
execute if score #zs room matches 18 positioned 44 206 52 run function rlk:room/prop/sd_dry
execute if score #zs room matches 18 positioned 54 206 58 run function rlk:room/prop/sd_dry
execute if score #zs room matches 18 positioned 41 206 50 run function rlk:room/prop/sd_dry
execute if score #zs room matches 18 positioned 21 206 27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 18 positioned 28 209 25 run function rlk:room/prop/sd_bush
execute if score #zs room matches 18 positioned 27 209 28 run function rlk:room/prop/sd_bush
execute if score #zs room matches 18 run setblock 6 214 41 minecraft:dead_bush keep
execute if score #zs room matches 18 run setblock 54 213 45 minecraft:dead_bush keep
execute if score #zs room matches 18 run setblock 56 214 43 minecraft:dead_bush keep
execute if score #zs room matches 18 run setblock 57 214 43 minecraft:dead_bush keep
execute if score #zs room matches 18 run setblock 57 214 44 minecraft:dead_bush keep
execute if score #zs room matches 18 run setblock 57 214 46 minecraft:dead_bush keep
execute if score #zs room matches 18 run setblock 58 214 44 minecraft:dead_bush keep
execute if score #zs room matches 19 positioned 7 206 49 run function rlk:room/prop/sd_palm
execute if score #zs room matches 19 positioned 9 206 55 run function rlk:room/prop/sd_palm
execute if score #zs room matches 19 positioned 29 206 58 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 19 positioned 33 207 45 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 19 positioned 38 206 49 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 19 positioned 43 209 58 run function rlk:room/prop/sd_obelisk
return 19
