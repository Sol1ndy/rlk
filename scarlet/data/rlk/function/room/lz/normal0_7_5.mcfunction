# 구역 건설 (normal0_7, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -60 20 212 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -60 39 212 -60 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -59 39 211 -41 minecraft:air
execute if score #zs room matches 1 run fill 21 212 -59 39 212 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:red_sand
execute if score #zs room matches 2 run fill 20 201 -40 20 212 -21 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 39 201 -40 39 212 -21 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 -21 38 212 -21 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 21 201 -40 38 211 -22 minecraft:air
execute if score #zs room matches 3 run fill 21 212 -40 38 212 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -60 59 200 -41 minecraft:red_sand
execute if score #zs room matches 3 run fill 59 201 -60 59 212 -41 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 40 201 -60 58 212 -60 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 40 201 -41 58 212 -41 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 40 201 -59 58 211 -42 minecraft:air
execute if score #zs room matches 4 run fill 40 212 -59 58 212 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 26 203 -49 30 203 -47 minecraft:sandstone
execute if score #zs room matches 4 run fill 32 203 -47 33 203 -45 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 40 203 -50 41 203 -47 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 28 203 -25 32 203 -24 minecraft:sandstone
execute if score #zs room matches 4 run fill 20 207 -56 20 210 -53 minecraft:sandstone
execute if score #zs room matches 4 run fill 20 204 -58 20 205 -53 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 20 201 -46 20 201 -46 minecraft:sandstone
execute if score #zs room matches 4 run fill 20 211 -46 20 213 -41 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 20 211 -53 20 213 -50 minecraft:sandstone
execute if score #zs room matches 4 run fill 20 203 -49 20 206 -47 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 25 205 -60 28 207 -60 minecraft:sandstone
execute if score #zs room matches 4 run fill 21 201 -60 25 201 -60 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill 20 207 -60 25 210 -60 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 24 208 -60 29 209 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 22 211 -60 22 212 -60 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 21 212 -60 21 213 -60 minecraft:terracotta
execute if score #zs room matches 4 run fill 20 201 -36 20 204 -31 minecraft:terracotta
execute if score #zs room matches 4 run fill 20 203 -23 20 203 -22 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 20 201 -34 20 204 -31 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 20 206 -36 20 208 -34 minecraft:sandstone
execute if score #zs room matches 4 run fill 20 205 -39 20 208 -34 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 20 209 -33 20 211 -30 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 39 211 -35 39 211 -34 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 39 209 -23 39 211 -23 minecraft:sandstone
execute if score #zs room matches 4 run fill 39 201 -40 39 202 -37 minecraft:sandstone
execute if score #zs room matches 4 run fill 39 204 -26 39 207 -25 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill 39 206 -28 39 206 -25 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 20 205 -21 22 207 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 20 211 -21 22 211 -21 minecraft:sandstone
execute if score #zs room matches 4 run fill 32 204 -21 33 207 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 29 209 -21 33 212 -21 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 59 204 -43 59 205 -43 minecraft:sandstone
execute if score #zs room matches 4 run fill 59 208 -51 59 211 -48 minecraft:terracotta
execute if score #zs room matches 4 run fill 59 213 -55 59 213 -55 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill 59 210 -49 59 211 -48 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 48 207 -60 53 207 -60 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 49 201 -60 53 201 -60 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 52 202 -60 55 203 -60 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill 52 201 -41 54 202 -41 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 49 206 -41 54 206 -41 minecraft:terracotta
execute if score #zs room matches 4 run fill 49 201 -41 53 201 -41 minecraft:sandstone
execute if score #zs room matches 4 run fill 47 203 -41 52 204 -41 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 57 212 -41 59 213 -41 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 41 205 -41 43 205 -41 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 20 213 -60 20 213 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 213 -60 39 213 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 213 -59 39 213 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 213 -40 20 213 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 213 -40 39 213 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 213 -21 38 213 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 213 -40 38 213 -22 minecraft:air
execute if score #zs room matches 4 run fill 59 213 -60 59 213 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 213 -60 58 213 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 213 -41 58 213 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 213 -59 58 213 -42 minecraft:air
execute if score #zs room matches 4 run fill 21 201 -59 38 202 -58 minecraft:sandstone
execute if score #zs room matches 4 run fill 21 203 -59 38 203 -58 minecraft:red_sand
execute if score #zs room matches 4 run fill 43 201 -59 46 202 -50 minecraft:sandstone
execute if score #zs room matches 4 run fill 43 203 -59 46 203 -50 minecraft:red_sand
execute if score #zs room matches 4 run fill 53 201 -59 58 202 -43 minecraft:sandstone
execute if score #zs room matches 4 run fill 53 203 -59 58 203 -43 minecraft:red_sand
execute if score #zs room matches 4 run fill 21 201 -57 23 202 -22 minecraft:sandstone
execute if score #zs room matches 4 run fill 21 203 -57 23 203 -22 minecraft:red_sand
execute if score #zs room matches 4 run fill 26 201 -57 33 202 -35 minecraft:sandstone
execute if score #zs room matches 4 run fill 26 203 -57 33 203 -35 minecraft:red_sand
execute if score #zs room matches 4 run fill 36 201 -57 38 202 -47 minecraft:sandstone
execute if score #zs room matches 4 run fill 36 203 -57 38 203 -47 minecraft:red_sand
execute if score #zs room matches 4 run fill 47 201 -57 52 202 -51 minecraft:sandstone
execute if score #zs room matches 4 run fill 47 203 -57 52 203 -51 minecraft:red_sand
execute if score #zs room matches 4 run fill 39 201 -56 42 202 -47 minecraft:sandstone
execute if score #zs room matches 4 run fill 39 203 -56 42 203 -47 minecraft:red_sand
execute if score #zs room matches 4 run fill 24 201 -55 25 202 -22 minecraft:sandstone
execute if score #zs room matches 4 run fill 24 203 -55 25 203 -22 minecraft:red_sand
execute if score #zs room matches 4 run fill 34 201 -55 35 202 -34 minecraft:sandstone
execute if score #zs room matches 4 run fill 34 203 -55 35 203 -34 minecraft:red_sand
execute if score #zs room matches 4 run fill 47 201 -50 47 202 -50 minecraft:sandstone
execute if score #zs room matches 4 run fill 47 203 -50 47 203 -50 minecraft:red_sand
execute if score #zs room matches 4 run fill 51 201 -50 52 202 -50 minecraft:sandstone
execute if score #zs room matches 4 run fill 51 203 -50 52 203 -50 minecraft:red_sand
execute if score #zs room matches 4 run fill 43 201 -49 45 202 -49 minecraft:sandstone
execute if score #zs room matches 4 run fill 43 203 -49 45 203 -49 minecraft:red_sand
execute if score #zs room matches 4 run fill 52 201 -49 52 202 -43 minecraft:sandstone
execute if score #zs room matches 4 run fill 52 203 -49 52 203 -43 minecraft:red_sand
execute if score #zs room matches 4 run fill 43 201 -48 44 202 -48 minecraft:sandstone
execute if score #zs room matches 4 run fill 43 203 -48 44 203 -48 minecraft:red_sand
execute if score #zs room matches 4 run fill 43 201 -47 43 202 -46 minecraft:sandstone
execute if score #zs room matches 4 run fill 43 203 -47 43 203 -46 minecraft:red_sand
execute if score #zs room matches 4 run fill 36 201 -46 36 202 -46 minecraft:sandstone
execute if score #zs room matches 4 run fill 36 203 -46 36 203 -46 minecraft:red_sand
execute if score #zs room matches 4 run fill 42 201 -46 42 202 -46 minecraft:sandstone
execute if score #zs room matches 4 run fill 42 203 -46 42 203 -46 minecraft:red_sand
execute if score #zs room matches 4 run fill 43 201 -42 43 202 -42 minecraft:sandstone
execute if score #zs room matches 4 run fill 43 203 -42 43 203 -42 minecraft:red_sand
execute if score #zs room matches 4 run fill 55 201 -42 58 202 -42 minecraft:sandstone
execute if score #zs room matches 4 run fill 55 203 -42 58 203 -42 minecraft:red_sand
execute if score #zs room matches 4 run fill 36 201 -40 36 202 -34 minecraft:sandstone
execute if score #zs room matches 4 run fill 36 203 -40 36 203 -34 minecraft:red_sand
execute if score #zs room matches 4 run fill 37 201 -39 38 202 -34 minecraft:sandstone
execute if score #zs room matches 4 run fill 37 203 -39 38 203 -34 minecraft:red_sand
execute if score #zs room matches 4 run fill 26 201 -34 29 202 -34 minecraft:sandstone
execute if score #zs room matches 4 run fill 26 203 -34 29 203 -34 minecraft:red_sand
execute if score #zs room matches 4 run fill 33 201 -34 33 202 -34 minecraft:sandstone
execute if score #zs room matches 4 run fill 33 203 -34 33 203 -34 minecraft:red_sand
execute if score #zs room matches 4 run fill 26 201 -33 27 202 -32 minecraft:sandstone
execute if score #zs room matches 4 run fill 26 203 -33 27 203 -32 minecraft:red_sand
execute if score #zs room matches 4 run fill 38 201 -33 38 202 -33 minecraft:sandstone
execute if score #zs room matches 4 run fill 38 203 -33 38 203 -33 minecraft:red_sand
execute if score #zs room matches 4 run fill 26 201 -31 26 202 -22 minecraft:sandstone
execute if score #zs room matches 4 run fill 26 203 -31 26 203 -22 minecraft:red_sand
execute if score #zs room matches 4 run fill 27 201 -28 27 202 -22 minecraft:sandstone
execute if score #zs room matches 4 run fill 27 203 -28 27 203 -22 minecraft:red_sand
execute if score #zs room matches 4 run fill 28 201 -26 35 202 -22 minecraft:sandstone
execute if score #zs room matches 5 run fill 28 203 -26 35 203 -22 minecraft:red_sand
execute if score #zs room matches 6 run fill 48 201 -50 50 203 -42 minecraft:sandstone
execute if score #zs room matches 7 run fill 48 204 -50 50 204 -42 minecraft:red_sand
execute if score #zs room matches 7 run fill 46 201 -49 47 203 -42 minecraft:sandstone
execute if score #zs room matches 7 run fill 46 204 -49 47 204 -42 minecraft:red_sand
execute if score #zs room matches 7 run fill 51 201 -49 51 203 -42 minecraft:sandstone
execute if score #zs room matches 7 run fill 51 204 -49 51 204 -42 minecraft:red_sand
execute if score #zs room matches 7 run fill 45 201 -48 45 203 -42 minecraft:sandstone
execute if score #zs room matches 7 run fill 45 204 -48 45 204 -42 minecraft:red_sand
execute if score #zs room matches 7 run fill 44 201 -47 44 203 -42 minecraft:sandstone
execute if score #zs room matches 7 run fill 44 204 -47 44 204 -42 minecraft:red_sand
execute if score #zs room matches 7 run fill 37 201 -46 41 203 -46 minecraft:sandstone
execute if score #zs room matches 7 run fill 37 204 -46 41 204 -46 minecraft:red_sand
execute if score #zs room matches 7 run fill 36 201 -45 37 203 -45 minecraft:sandstone
execute if score #zs room matches 7 run fill 36 204 -45 37 204 -45 minecraft:red_sand
execute if score #zs room matches 7 run fill 41 201 -45 43 203 -45 minecraft:sandstone
execute if score #zs room matches 7 run fill 41 204 -45 43 204 -45 minecraft:red_sand
execute if score #zs room matches 7 run fill 36 201 -44 36 203 -41 minecraft:sandstone
execute if score #zs room matches 7 run fill 36 204 -44 36 204 -41 minecraft:red_sand
execute if score #zs room matches 7 run fill 42 201 -44 43 203 -43 minecraft:sandstone
execute if score #zs room matches 7 run fill 42 204 -44 43 204 -43 minecraft:red_sand
execute if score #zs room matches 7 run fill 42 201 -42 42 203 -42 minecraft:sandstone
execute if score #zs room matches 7 run fill 42 204 -42 42 204 -42 minecraft:red_sand
execute if score #zs room matches 7 run fill 52 201 -42 54 203 -42 minecraft:sandstone
execute if score #zs room matches 7 run fill 52 204 -42 54 204 -42 minecraft:red_sand
execute if score #zs room matches 7 run fill 37 201 -41 37 203 -40 minecraft:sandstone
execute if score #zs room matches 7 run fill 37 204 -41 37 204 -40 minecraft:red_sand
execute if score #zs room matches 7 run fill 38 201 -40 38 203 -40 minecraft:sandstone
execute if score #zs room matches 7 run fill 38 204 -40 38 204 -40 minecraft:red_sand
execute if score #zs room matches 7 run fill 30 201 -34 32 203 -34 minecraft:sandstone
execute if score #zs room matches 7 run fill 30 204 -34 32 204 -34 minecraft:red_sand
execute if score #zs room matches 7 run fill 28 201 -33 29 203 -33 minecraft:sandstone
execute if score #zs room matches 7 run fill 28 204 -33 29 204 -33 minecraft:red_sand
execute if score #zs room matches 7 run fill 33 201 -33 37 203 -33 minecraft:sandstone
execute if score #zs room matches 7 run fill 33 204 -33 37 204 -33 minecraft:red_sand
execute if score #zs room matches 7 run fill 28 201 -32 28 203 -32 minecraft:sandstone
execute if score #zs room matches 7 run fill 28 204 -32 28 204 -32 minecraft:red_sand
execute if score #zs room matches 7 run fill 34 201 -32 38 203 -32 minecraft:sandstone
execute if score #zs room matches 8 run fill 34 204 -32 38 204 -32 minecraft:red_sand
execute if score #zs room matches 8 run fill 27 201 -31 27 203 -29 minecraft:sandstone
execute if score #zs room matches 8 run fill 27 204 -31 27 204 -29 minecraft:red_sand
execute if score #zs room matches 8 run fill 37 201 -31 38 203 -31 minecraft:sandstone
execute if score #zs room matches 8 run fill 37 204 -31 38 204 -31 minecraft:red_sand
execute if score #zs room matches 8 run fill 28 201 -28 28 203 -27 minecraft:sandstone
execute if score #zs room matches 8 run fill 28 204 -28 28 204 -27 minecraft:red_sand
execute if score #zs room matches 8 run fill 29 201 -27 35 203 -27 minecraft:sandstone
execute if score #zs room matches 8 run fill 29 204 -27 35 204 -27 minecraft:red_sand
execute if score #zs room matches 8 run fill 36 201 -26 36 203 -22 minecraft:sandstone
execute if score #zs room matches 8 run fill 36 204 -26 36 204 -22 minecraft:red_sand
execute if score #zs room matches 8 run fill 37 201 -23 38 203 -22 minecraft:sandstone
execute if score #zs room matches 8 run fill 37 204 -23 38 204 -22 minecraft:red_sand
execute if score #zs room matches 8 run fill 38 201 -45 40 204 -42 minecraft:sandstone
execute if score #zs room matches 8 run fill 38 205 -45 40 205 -42 minecraft:red_sand
execute if score #zs room matches 8 run fill 37 201 -44 37 204 -42 minecraft:sandstone
execute if score #zs room matches 8 run fill 37 205 -44 37 205 -42 minecraft:red_sand
execute if score #zs room matches 8 run fill 41 201 -44 41 204 -42 minecraft:sandstone
execute if score #zs room matches 8 run fill 41 205 -44 41 205 -42 minecraft:red_sand
execute if score #zs room matches 8 run fill 38 201 -41 39 204 -41 minecraft:sandstone
execute if score #zs room matches 8 run fill 38 205 -41 39 205 -41 minecraft:red_sand
execute if score #zs room matches 8 run fill 30 201 -33 32 204 -33 minecraft:sandstone
execute if score #zs room matches 8 run fill 30 205 -33 32 205 -33 minecraft:red_sand
execute if score #zs room matches 8 run fill 29 201 -32 30 204 -32 minecraft:sandstone
execute if score #zs room matches 8 run fill 29 205 -32 30 205 -32 minecraft:red_sand
execute if score #zs room matches 8 run fill 32 201 -32 33 204 -32 minecraft:sandstone
execute if score #zs room matches 8 run fill 32 205 -32 33 205 -32 minecraft:red_sand
execute if score #zs room matches 8 run fill 28 201 -31 29 204 -31 minecraft:sandstone
execute if score #zs room matches 8 run fill 28 205 -31 29 205 -31 minecraft:red_sand
execute if score #zs room matches 8 run fill 33 201 -31 36 204 -31 minecraft:sandstone
execute if score #zs room matches 8 run fill 33 205 -31 36 205 -31 minecraft:red_sand
execute if score #zs room matches 8 run fill 28 201 -30 28 204 -29 minecraft:sandstone
execute if score #zs room matches 8 run fill 28 205 -30 28 205 -29 minecraft:red_sand
execute if score #zs room matches 8 run fill 34 201 -30 38 204 -30 minecraft:sandstone
execute if score #zs room matches 8 run fill 34 205 -30 38 205 -30 minecraft:red_sand
execute if score #zs room matches 8 run fill 29 201 -29 29 204 -28 minecraft:sandstone
execute if score #zs room matches 8 run fill 29 205 -29 29 205 -28 minecraft:red_sand
execute if score #zs room matches 8 run fill 33 201 -29 37 204 -28 minecraft:sandstone
execute if score #zs room matches 8 run fill 33 205 -29 37 205 -28 minecraft:red_sand
execute if score #zs room matches 8 run fill 30 201 -28 32 204 -28 minecraft:sandstone
execute if score #zs room matches 8 run fill 30 205 -28 32 205 -28 minecraft:red_sand
execute if score #zs room matches 8 run fill 36 201 -27 37 204 -27 minecraft:sandstone
execute if score #zs room matches 8 run fill 36 205 -27 37 205 -27 minecraft:red_sand
execute if score #zs room matches 8 run fill 37 201 -26 37 204 -24 minecraft:sandstone
execute if score #zs room matches 8 run fill 37 205 -26 37 205 -24 minecraft:red_sand
execute if score #zs room matches 8 run fill 31 201 -32 31 205 -29 minecraft:sandstone
execute if score #zs room matches 8 run fill 31 206 -32 31 206 -29 minecraft:red_sand
execute if score #zs room matches 8 run fill 30 201 -31 30 205 -29 minecraft:sandstone
execute if score #zs room matches 8 run fill 30 206 -31 30 206 -29 minecraft:red_sand
execute if score #zs room matches 8 run fill 32 201 -31 32 205 -29 minecraft:sandstone
execute if score #zs room matches 8 run fill 32 206 -31 32 206 -29 minecraft:red_sand
execute if score #zs room matches 8 run fill 29 201 -30 29 205 -30 minecraft:sandstone
execute if score #zs room matches 8 run fill 29 206 -30 29 206 -30 minecraft:red_sand
execute if score #zs room matches 8 run fill 33 201 -30 33 205 -30 minecraft:sandstone
execute if score #zs room matches 8 run fill 33 206 -30 33 206 -30 minecraft:red_sand
execute if score #zs room matches 8 run fill 34 201 -57 35 208 -56 minecraft:smooth_red_sandstone
execute if score #zs room matches 8 run fill 34 209 -57 35 209 -56 minecraft:red_sand
execute if score #zs room matches 8 run fill 39 201 -59 42 209 -57 minecraft:terracotta
execute if score #zs room matches 8 run fill 39 210 -59 42 210 -57 minecraft:red_sand
execute if score #zs room matches 8 run fill 51 201 -59 52 210 -59 minecraft:smooth_red_sandstone
execute if score #zs room matches 8 run fill 51 211 -59 52 211 -59 minecraft:red_sand
execute if score #zs room matches 8 run fill 47 201 -58 47 210 -58 minecraft:smooth_red_sandstone
execute if score #zs room matches 8 run fill 47 211 -58 47 211 -58 minecraft:red_sand
execute if score #zs room matches 8 run fill 24 201 -56 25 210 -56 minecraft:smooth_red_sandstone
execute if score #zs room matches 8 run fill 24 211 -56 25 211 -56 minecraft:red_sand
execute if score #zs room matches 8 run fill 38 201 -29 38 210 -24 minecraft:smooth_red_sandstone
execute if score #zs room matches 8 run fill 38 211 -29 38 211 -24 minecraft:red_sand
execute if score #zs room matches 8 run fill 47 201 -59 50 210 -59 minecraft:terracotta
execute if score #zs room matches 8 run fill 47 211 -59 50 211 -59 minecraft:red_sand
execute if score #zs room matches 8 run fill 48 201 -58 52 210 -58 minecraft:terracotta
execute if score #zs room matches 8 run fill 48 211 -58 52 211 -58 minecraft:red_sand
execute if score #zs room matches 8 run fill 24 201 -57 25 210 -57 minecraft:terracotta
execute if score #zs room matches 8 run fill 24 211 -57 25 211 -57 minecraft:red_sand
execute if score #zs room matches 8 positioned 30 204 -59 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 8 positioned 52 204 -43 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 47 205 -43 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 33 204 -58 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 36 206 -30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 45 205 -48 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 34 204 -25 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 45 204 -51 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 48 205 -50 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 26 204 -23 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 33 204 -37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 37 204 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 47 204 -53 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 39 206 -42 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 35 204 -43 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 50 205 -50 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 run setblock 24 212 -56 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 35 210 -57 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 38 212 -28 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 38 212 -27 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 38 212 -26 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 38 212 -24 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 41 211 -57 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 42 211 -59 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 42 211 -57 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 47 212 -59 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 51 212 -59 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 51 212 -58 minecraft:dead_bush keep
execute if score #zs room matches 9 positioned 33 206 -31 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned 30 207 -29 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned 30 206 -32 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned 52 204 -54 run function rlk:room/prop/sd_palm
execute if score #zs room matches 9 positioned 26 204 -41 run function rlk:room/prop/sd_palm
return 9
