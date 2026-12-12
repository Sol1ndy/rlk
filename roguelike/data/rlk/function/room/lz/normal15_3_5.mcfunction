# 구역 건설 (normal15_3, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 1 -21 208 19 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 19 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 20 -40 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 39 -21 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 20 -21 208 38 minecraft:air
execute if score #zs room matches 1 run fill -39 209 20 -21 209 38 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 201 0 -2 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 201 1 -2 208 19 minecraft:air
execute if score #zs room matches 1 run fill -20 209 1 -2 209 19 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill -1 201 20 -1 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 201 39 -2 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 201 20 -2 208 38 minecraft:air
execute if score #zs room matches 1 run fill -20 209 20 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -18 200 20 -14 200 21 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -15 200 17 -13 200 18 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -8 200 4 -6 200 5 minecraft:sandstone
execute if score #zs room matches 1 run fill -24 200 19 -20 200 22 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 205 0 -40 205 0 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -40 204 5 -40 207 8 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -40 207 13 -40 208 13 minecraft:terracotta
execute if score #zs room matches 1 run fill -40 204 4 -40 206 4 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 202 5 -40 202 10 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 201 3 -40 201 3 minecraft:terracotta
execute if score #zs room matches 1 run fill -25 204 0 -22 204 0 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -33 205 0 -30 208 0 minecraft:sandstone
execute if score #zs room matches 1 run fill -39 201 0 -34 202 0 minecraft:terracotta
execute if score #zs room matches 1 run fill -40 206 25 -40 206 28 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 201 36 -40 202 39 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -40 201 26 -40 201 31 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -40 201 21 -40 203 22 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -27 202 39 -26 205 39 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -39 201 39 -36 201 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -38 203 39 -33 206 39 minecraft:sandstone
execute if score #zs room matches 1 run fill -38 202 39 -35 204 39 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -32 201 39 -31 203 39 minecraft:sandstone
execute if score #zs room matches 1 run fill -37 205 39 -37 208 39 minecraft:terracotta
execute if score #zs room matches 1 run fill -1 201 2 -1 202 6 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -1 203 7 -1 205 12 minecraft:terracotta
execute if score #zs room matches 1 run fill -1 201 2 -1 202 4 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -1 210 9 -1 210 10 minecraft:terracotta
execute if score #zs room matches 1 run fill -1 209 14 -1 209 17 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -9 206 0 -7 208 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -16 201 0 -16 203 0 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -11 201 0 -7 204 0 minecraft:sandstone
execute if score #zs room matches 1 run fill -11 210 0 -8 210 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -1 208 21 -1 210 22 minecraft:sandstone
execute if score #zs room matches 1 run fill -1 208 32 -1 210 32 minecraft:terracotta
execute if score #zs room matches 1 run fill -1 210 28 -1 210 33 minecraft:terracotta
execute if score #zs room matches 1 run fill -9 205 39 -6 208 39 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -20 209 39 -15 210 39 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -9 201 39 -8 204 39 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -9 205 39 -7 208 39 minecraft:terracotta
execute if score #zs room matches 1 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 1 -21 210 19 minecraft:air
execute if score #zs room matches 1 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 39 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 20 -21 210 38 minecraft:air
execute if score #zs room matches 1 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -20 210 1 -2 210 19 minecraft:air
execute if score #zs room matches 1 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -20 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -20 210 20 -2 210 38 minecraft:air
execute if score #zs room matches 1 run fill -32 201 4 -32 201 6 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 6 -18 201 8 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 7 -16 201 8 minecraft:red_sand
execute if score #zs room matches 1 run fill -25 201 9 -19 201 9 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 9 -16 201 9 minecraft:red_sand
execute if score #zs room matches 1 run fill -25 201 10 -24 201 13 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 10 -18 201 12 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 11 -30 201 12 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 12 -35 201 13 minecraft:red_sand
execute if score #zs room matches 1 run fill -29 201 12 -28 201 13 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 13 -37 201 21 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 13 -34 201 13 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 13 -30 201 13 minecraft:red_sand
execute if score #zs room matches 1 run fill -27 201 13 -27 201 16 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 13 -15 201 13 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 14 -36 201 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -28 201 14 -28 201 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -24 201 14 -23 201 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 14 -16 201 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -38 201 15 -38 201 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -26 201 15 -25 201 17 minecraft:red_sand
execute if score #zs room matches 1 run fill -22 201 15 -18 201 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -25 201 18 -25 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 19 -36 201 22 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 21 -34 201 22 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 22 -33 201 24 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 22 -14 201 24 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 23 -34 201 24 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 23 -32 201 24 minecraft:red_sand
execute if score #zs room matches 1 run fill -26 201 23 -26 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -31 201 24 -31 201 24 minecraft:red_sand
execute if score #zs room matches 1 run fill -27 201 24 -27 201 26 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 25 -28 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 25 -16 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -14 201 25 -14 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -29 201 26 -28 201 26 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 26 -18 201 28 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 26 -6 201 26 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 27 -19 201 28 minecraft:red_sand
execute if score #zs room matches 1 run fill -6 201 27 -5 201 29 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 28 -14 201 28 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 29 -13 201 35 minecraft:red_sand
execute if score #zs room matches 1 run fill -6 201 30 -6 201 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 34 -12 201 35 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 5 -33 201 5 minecraft:sandstone
execute if score #zs room matches 1 run fill -33 202 5 -33 202 5 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 9 -17 201 9 minecraft:sandstone
execute if score #zs room matches 1 run fill -18 202 9 -17 202 9 minecraft:red_sand
execute if score #zs room matches 1 run fill -23 201 10 -19 201 13 minecraft:sandstone
execute if score #zs room matches 1 run fill -23 202 10 -19 202 13 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 10 -17 201 13 minecraft:sandstone
execute if score #zs room matches 1 run fill -17 202 10 -17 202 13 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 13 -31 201 21 minecraft:sandstone
execute if score #zs room matches 1 run fill -33 202 13 -31 202 21 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 13 -18 201 14 minecraft:sandstone
execute if score #zs room matches 1 run fill -18 202 13 -18 202 14 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 14 -34 201 20 minecraft:sandstone
execute if score #zs room matches 1 run fill -35 202 14 -34 202 20 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 14 -29 201 24 minecraft:sandstone
execute if score #zs room matches 1 run fill -30 202 14 -29 202 24 minecraft:red_sand
execute if score #zs room matches 1 run fill -22 201 14 -19 201 14 minecraft:sandstone
execute if score #zs room matches 1 run fill -22 202 14 -19 202 14 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 16 -36 201 18 minecraft:sandstone
execute if score #zs room matches 1 run fill -36 202 16 -36 202 18 minecraft:red_sand
execute if score #zs room matches 1 run fill -28 201 16 -28 201 24 minecraft:sandstone
execute if score #zs room matches 1 run fill -28 202 16 -28 202 24 minecraft:red_sand
execute if score #zs room matches 1 run fill -27 201 17 -27 201 23 minecraft:sandstone
execute if score #zs room matches 1 run fill -27 202 17 -27 202 23 minecraft:red_sand
execute if score #zs room matches 1 run fill -26 201 18 -26 201 22 minecraft:sandstone
execute if score #zs room matches 1 run fill -26 202 18 -26 202 22 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 22 -31 201 22 minecraft:sandstone
execute if score #zs room matches 1 run fill -32 202 22 -31 202 22 minecraft:red_sand
execute if score #zs room matches 1 run fill -31 201 23 -31 201 23 minecraft:sandstone
execute if score #zs room matches 1 run fill -31 202 23 -31 202 23 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 25 -31 201 25 minecraft:sandstone
execute if score #zs room matches 1 run fill -32 202 25 -31 202 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 25 -15 201 25 minecraft:sandstone
execute if score #zs room matches 1 run fill -15 202 25 -15 202 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 26 -16 201 27 minecraft:sandstone
execute if score #zs room matches 1 run fill -17 202 26 -16 202 27 minecraft:red_sand
execute if score #zs room matches 1 run fill -14 201 26 -14 201 27 minecraft:sandstone
execute if score #zs room matches 1 run fill -14 202 26 -14 202 27 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 27 -15 201 27 minecraft:sandstone
execute if score #zs room matches 1 run fill -15 202 27 -15 202 27 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 27 -7 201 27 minecraft:sandstone
execute if score #zs room matches 1 run fill -13 202 27 -7 202 27 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 28 -13 201 28 minecraft:sandstone
execute if score #zs room matches 1 run fill -13 202 28 -13 202 28 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 201 28 -7 201 30 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 202 28 -7 202 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 29 -12 201 33 minecraft:sandstone
execute if score #zs room matches 1 run fill -12 202 29 -12 202 33 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 4 -33 201 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -33 202 4 -33 202 4 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 6 -33 201 6 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -33 202 6 -33 202 6 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 25 -33 201 25 minecraft:terracotta
execute if score #zs room matches 1 run fill -33 202 25 -33 202 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 5 -34 202 5 minecraft:sandstone
execute if score #zs room matches 1 run fill -34 203 5 -34 203 5 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 11 -16 202 11 minecraft:sandstone
execute if score #zs room matches 1 run fill -16 203 11 -16 203 11 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 26 -15 202 26 minecraft:sandstone
execute if score #zs room matches 1 run fill -15 203 26 -15 203 26 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 28 -9 202 28 minecraft:sandstone
execute if score #zs room matches 1 run fill -12 203 28 -9 203 28 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 29 -9 202 30 minecraft:sandstone
execute if score #zs room matches 1 run fill -11 203 29 -9 203 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 4 -34 202 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -34 203 4 -34 203 4 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 10 -16 202 10 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -16 203 10 -16 203 10 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 12 -16 202 12 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -16 203 12 -16 203 12 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 26 -31 202 31 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -33 203 26 -31 203 31 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 30 -34 202 32 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -36 203 30 -34 203 32 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 30 -30 202 32 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -30 203 30 -30 203 32 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 31 -7 202 35 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -9 203 31 -7 203 35 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 34 -10 202 35 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -11 203 34 -10 203 35 minecraft:red_sand
execute if score #zs room matches 1 run fill -6 201 34 -4 202 35 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -6 203 34 -4 203 35 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 6 -34 202 6 minecraft:terracotta
execute if score #zs room matches 1 run fill -34 203 6 -34 203 6 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 26 -34 202 29 minecraft:terracotta
execute if score #zs room matches 1 run fill -36 203 26 -34 203 29 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 26 -30 202 29 minecraft:terracotta
execute if score #zs room matches 1 run fill -30 203 26 -30 203 29 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 31 -10 202 33 minecraft:terracotta
execute if score #zs room matches 1 run fill -11 203 31 -10 203 33 minecraft:red_sand
execute if score #zs room matches 1 run fill -6 201 31 -4 202 33 minecraft:terracotta
execute if score #zs room matches 1 run fill -6 203 31 -4 203 33 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 32 -31 202 32 minecraft:terracotta
execute if score #zs room matches 1 run fill -33 203 32 -31 203 32 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 4 -35 203 5 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -39 204 4 -35 204 5 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 6 -37 203 7 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -39 204 6 -37 204 7 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 8 -13 203 9 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -15 204 8 -13 204 9 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 10 -8 203 12 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -9 204 10 -8 204 12 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 12 -10 203 12 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -15 204 12 -10 204 12 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 6 -35 203 7 minecraft:terracotta
execute if score #zs room matches 1 run fill -36 204 6 -35 204 7 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 8 -8 203 9 minecraft:terracotta
execute if score #zs room matches 1 run fill -12 204 8 -8 204 9 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 10 -10 203 11 minecraft:terracotta
execute if score #zs room matches 1 run fill -15 204 10 -10 204 11 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 19 -39 205 22 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -39 206 19 -39 206 22 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 201 15 -7 206 16 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -8 207 15 -7 207 16 minecraft:red_sand
execute if score #zs room matches 1 run fill -26 201 32 -25 207 33 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -26 208 32 -25 208 33 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 38 -33 207 38 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -37 208 38 -33 208 38 minecraft:red_sand
execute if score #zs room matches 1 run fill -29 186 0 -20 199 7 minecraft:sandstone
execute if score #zs room matches 1 run fill -12 186 20 -1 199 24 minecraft:sandstone
execute if score #zs room matches 1 run fill -28 186 1 -21 186 6 minecraft:sandstone
execute if score #zs room matches 1 run fill -28 187 1 -21 188 6 minecraft:sand
execute if score #zs room matches 1 run fill -28 189 1 -21 201 6 minecraft:air
execute if score #zs room matches 1 run fill -11 186 21 -2 186 23 minecraft:sandstone
execute if score #zs room matches 1 run fill -11 187 21 -2 188 23 minecraft:sand
execute if score #zs room matches 2 run fill -11 189 21 -2 201 23 minecraft:air
execute if score #zs room matches 3 positioned -30 202 12 run function rlk:room/prop/sd_rock
execute if score #zs room matches 4 positioned -11 204 35 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned -17 201 29 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned -34 204 32 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned -25 202 22 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 8 positioned -39 201 11 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 9 positioned -28 203 17 run function rlk:room/prop/sd_pots
execute if score #zs room matches 9 positioned -37 201 25 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 9 positioned -18 203 13 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned -3 201 12 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned -34 203 19 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 9 positioned -30 201 3 run function rlk:room/prop/sd_rock
execute if score #zs room matches 9 positioned -23 201 29 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 9 positioned -3 201 9 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned -3 201 25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -15 205 12 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -20 201 20 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -18 201 24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -38 205 5 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -22 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -29 203 23 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -29 203 22 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -8 201 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -2 201 19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -39 201 18 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -13 201 15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -18 202 6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -2 201 35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -32 202 6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -8 203 28 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -23 201 22 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -25 202 13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -35 203 20 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -12 203 32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -23 201 30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -36 201 24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -21 201 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -17 201 36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -18 201 4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -14 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 run setblock -35 209 38 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock -33 209 38 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock -26 209 32 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock -25 209 32 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock -25 209 33 minecraft:dead_bush keep
execute if score #zs room matches 10 positioned -31 203 16 run function rlk:room/prop/sd_palm
execute if score #zs room matches 10 positioned -7 204 33 run function rlk:room/prop/sd_obelisk
return 10
