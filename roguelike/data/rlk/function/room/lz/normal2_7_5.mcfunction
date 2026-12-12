# 구역 건설 (normal2_7, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 0 -40 211 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 0 -21 211 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 19 -21 211 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 1 -21 210 18 minecraft:air
execute if score #zs room matches 1 run fill -39 211 1 -21 211 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:red_sand
execute if score #zs room matches 2 run fill -1 201 0 -1 211 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -20 201 0 -2 211 0 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -20 201 1 -2 210 19 minecraft:air
execute if score #zs room matches 2 run fill -20 211 1 -2 211 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 20 -1 200 39 minecraft:red_sand
execute if score #zs room matches 3 run fill -20 201 20 -20 211 39 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -1 201 20 -1 211 39 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill -19 201 39 -2 211 39 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill -19 201 20 -2 210 38 minecraft:air
execute if score #zs room matches 4 run fill -19 211 20 -2 211 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -21 202 7 -20 202 10 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill -21 202 10 -19 202 12 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -26 202 11 -22 202 14 minecraft:sand
execute if score #zs room matches 4 run fill -32 202 13 -30 202 15 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill -31 202 15 -30 202 18 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill -28 202 11 -25 202 13 minecraft:sand
execute if score #zs room matches 4 run fill -40 212 18 -40 212 18 minecraft:sandstone
execute if score #zs room matches 4 run fill -40 203 14 -40 203 16 minecraft:terracotta
execute if score #zs room matches 4 run fill -40 202 4 -40 203 6 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -40 204 4 -40 207 8 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -40 206 3 -40 209 4 minecraft:terracotta
execute if score #zs room matches 4 run fill -26 210 0 -25 212 0 minecraft:terracotta
execute if score #zs room matches 4 run fill -38 212 0 -36 212 0 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -29 209 0 -27 209 0 minecraft:sandstone
execute if score #zs room matches 4 run fill -29 209 0 -25 210 0 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -34 208 19 -29 208 19 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -28 211 19 -28 212 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -23 206 19 -22 206 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -34 207 19 -32 209 19 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -1 208 9 -1 210 9 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -1 207 15 -1 207 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -1 212 10 -1 212 14 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -10 206 0 -7 207 0 minecraft:sandstone
execute if score #zs room matches 4 run fill -15 210 0 -10 211 0 minecraft:sandstone
execute if score #zs room matches 4 run fill -20 205 0 -16 207 0 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -12 206 0 -7 209 0 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -11 204 0 -7 204 0 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -20 211 29 -20 212 34 minecraft:terracotta
execute if score #zs room matches 4 run fill -20 208 29 -20 209 30 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -20 201 34 -20 203 36 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -1 207 37 -1 208 37 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -1 207 21 -1 207 25 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -1 203 25 -1 203 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -1 209 29 -1 211 30 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -1 206 30 -1 208 33 minecraft:terracotta
execute if score #zs room matches 4 run fill -1 210 34 -1 211 39 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -19 207 39 -16 208 39 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -13 203 39 -9 203 39 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -17 206 39 -16 209 39 minecraft:terracotta
execute if score #zs room matches 4 run fill -16 208 39 -16 209 39 minecraft:sandstone
execute if score #zs room matches 4 run fill -12 207 39 -8 209 39 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -40 212 0 -40 212 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 212 0 -21 212 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 212 19 -21 212 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 212 1 -21 212 18 minecraft:air
execute if score #zs room matches 4 run fill -1 212 0 -1 212 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 212 0 -2 212 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 212 1 -2 212 19 minecraft:air
execute if score #zs room matches 4 run fill -20 212 20 -20 212 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 212 20 -1 212 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 212 39 -2 212 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 212 20 -2 212 38 minecraft:air
execute if score #zs room matches 4 run fill -39 201 1 -34 201 3 minecraft:sandstone
execute if score #zs room matches 4 run fill -39 202 1 -34 202 3 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 1 -2 201 13 minecraft:sandstone
execute if score #zs room matches 4 run fill -19 202 1 -2 202 13 minecraft:red_sand
execute if score #zs room matches 4 run fill -20 201 2 -20 201 19 minecraft:sandstone
execute if score #zs room matches 4 run fill -20 202 2 -20 202 19 minecraft:red_sand
execute if score #zs room matches 4 run fill -35 201 4 -33 201 4 minecraft:sandstone
execute if score #zs room matches 4 run fill -35 202 4 -33 202 4 minecraft:red_sand
execute if score #zs room matches 4 run fill -21 201 4 -21 201 18 minecraft:sandstone
execute if score #zs room matches 4 run fill -21 202 4 -21 202 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -34 201 5 -33 201 5 minecraft:sandstone
execute if score #zs room matches 4 run fill -34 202 5 -33 202 5 minecraft:red_sand
execute if score #zs room matches 4 run fill -22 201 5 -22 201 18 minecraft:sandstone
execute if score #zs room matches 4 run fill -22 202 5 -22 202 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -33 201 6 -33 201 18 minecraft:sandstone
execute if score #zs room matches 4 run fill -33 202 6 -33 202 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -23 201 6 -23 201 18 minecraft:sandstone
execute if score #zs room matches 4 run fill -23 202 6 -23 202 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -24 201 7 -24 201 18 minecraft:sandstone
execute if score #zs room matches 4 run fill -24 202 7 -24 202 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -27 201 8 -25 201 18 minecraft:sandstone
execute if score #zs room matches 4 run fill -27 202 8 -25 202 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -32 201 9 -28 201 18 minecraft:sandstone
execute if score #zs room matches 5 run fill -32 202 9 -28 202 18 minecraft:red_sand
execute if score #zs room matches 5 run fill -34 201 11 -34 201 18 minecraft:sandstone
execute if score #zs room matches 5 run fill -34 202 11 -34 202 18 minecraft:red_sand
execute if score #zs room matches 5 run fill -35 201 12 -35 201 18 minecraft:sandstone
execute if score #zs room matches 5 run fill -35 202 12 -35 202 18 minecraft:red_sand
execute if score #zs room matches 5 run fill -39 201 13 -36 201 18 minecraft:sandstone
execute if score #zs room matches 5 run fill -39 202 13 -36 202 18 minecraft:red_sand
execute if score #zs room matches 5 run fill -19 201 14 -6 201 14 minecraft:sandstone
execute if score #zs room matches 5 run fill -19 202 14 -6 202 14 minecraft:red_sand
execute if score #zs room matches 5 run fill -19 201 15 -9 201 16 minecraft:sandstone
execute if score #zs room matches 5 run fill -19 202 15 -9 202 16 minecraft:red_sand
execute if score #zs room matches 5 run fill -19 201 17 -10 201 24 minecraft:sandstone
execute if score #zs room matches 6 run fill -19 202 17 -10 202 24 minecraft:red_sand
execute if score #zs room matches 6 run fill -9 201 20 -9 201 24 minecraft:sandstone
execute if score #zs room matches 6 run fill -9 202 20 -9 202 24 minecraft:red_sand
execute if score #zs room matches 6 run fill -8 201 22 -8 201 24 minecraft:sandstone
execute if score #zs room matches 6 run fill -8 202 22 -8 202 24 minecraft:red_sand
execute if score #zs room matches 6 run fill -7 201 23 -6 201 26 minecraft:sandstone
execute if score #zs room matches 6 run fill -7 202 23 -6 202 26 minecraft:red_sand
execute if score #zs room matches 6 run fill -2 201 23 -2 201 31 minecraft:sandstone
execute if score #zs room matches 6 run fill -2 202 23 -2 202 31 minecraft:red_sand
execute if score #zs room matches 6 run fill -5 201 24 -3 201 25 minecraft:sandstone
execute if score #zs room matches 6 run fill -5 202 24 -3 202 25 minecraft:red_sand
execute if score #zs room matches 6 run fill -19 201 25 -18 201 38 minecraft:sandstone
execute if score #zs room matches 6 run fill -19 202 25 -18 202 38 minecraft:red_sand
execute if score #zs room matches 6 run fill -4 201 26 -3 201 26 minecraft:sandstone
execute if score #zs room matches 6 run fill -4 202 26 -3 202 26 minecraft:red_sand
execute if score #zs room matches 6 run fill -7 201 27 -7 201 29 minecraft:sandstone
execute if score #zs room matches 6 run fill -7 202 27 -7 202 29 minecraft:red_sand
execute if score #zs room matches 6 run fill -3 201 27 -3 201 31 minecraft:sandstone
execute if score #zs room matches 6 run fill -3 202 27 -3 202 31 minecraft:red_sand
execute if score #zs room matches 6 run fill -10 201 28 -8 201 29 minecraft:sandstone
execute if score #zs room matches 6 run fill -10 202 28 -8 202 29 minecraft:red_sand
execute if score #zs room matches 6 run fill -6 201 28 -6 201 29 minecraft:sandstone
execute if score #zs room matches 6 run fill -6 202 28 -6 202 29 minecraft:red_sand
execute if score #zs room matches 6 run fill -4 201 28 -4 201 30 minecraft:sandstone
execute if score #zs room matches 6 run fill -4 202 28 -4 202 30 minecraft:red_sand
execute if score #zs room matches 6 run fill -5 201 29 -5 201 29 minecraft:sandstone
execute if score #zs room matches 6 run fill -5 202 29 -5 202 29 minecraft:red_sand
execute if score #zs room matches 6 run fill -17 201 30 -10 201 30 minecraft:sandstone
execute if score #zs room matches 6 run fill -17 202 30 -10 202 30 minecraft:red_sand
execute if score #zs room matches 6 run fill -17 201 31 -11 201 31 minecraft:sandstone
execute if score #zs room matches 6 run fill -17 202 31 -11 202 31 minecraft:red_sand
execute if score #zs room matches 6 run fill -17 201 32 -12 201 38 minecraft:sandstone
execute if score #zs room matches 6 run fill -17 202 32 -12 202 38 minecraft:red_sand
execute if score #zs room matches 6 run fill -11 201 37 -11 201 38 minecraft:sandstone
execute if score #zs room matches 6 run fill -11 202 37 -11 202 38 minecraft:red_sand
execute if score #zs room matches 6 run fill -10 201 38 -10 201 38 minecraft:sandstone
execute if score #zs room matches 6 run fill -10 202 38 -10 202 38 minecraft:red_sand
execute if score #zs room matches 6 run fill -33 201 1 -33 202 3 minecraft:sandstone
execute if score #zs room matches 6 run fill -33 203 1 -33 203 3 minecraft:red_sand
execute if score #zs room matches 6 run fill -32 201 2 -32 202 2 minecraft:sandstone
execute if score #zs room matches 6 run fill -32 203 2 -32 203 2 minecraft:red_sand
execute if score #zs room matches 6 run fill -22 201 2 -21 202 3 minecraft:sandstone
execute if score #zs room matches 6 run fill -22 203 2 -21 203 3 minecraft:red_sand
execute if score #zs room matches 6 run fill -39 201 4 -36 202 4 minecraft:sandstone
execute if score #zs room matches 6 run fill -39 203 4 -36 203 4 minecraft:red_sand
execute if score #zs room matches 6 run fill -22 201 4 -22 202 4 minecraft:sandstone
execute if score #zs room matches 6 run fill -22 203 4 -22 203 4 minecraft:red_sand
execute if score #zs room matches 6 run fill -36 201 5 -35 202 5 minecraft:sandstone
execute if score #zs room matches 6 run fill -36 203 5 -35 203 5 minecraft:red_sand
execute if score #zs room matches 6 run fill -25 201 5 -25 202 7 minecraft:sandstone
execute if score #zs room matches 6 run fill -25 203 5 -25 203 7 minecraft:red_sand
execute if score #zs room matches 6 run fill -23 201 5 -23 202 5 minecraft:sandstone
execute if score #zs room matches 6 run fill -23 203 5 -23 203 5 minecraft:red_sand
execute if score #zs room matches 6 run fill -35 201 6 -34 202 6 minecraft:sandstone
execute if score #zs room matches 6 run fill -35 203 6 -34 203 6 minecraft:red_sand
execute if score #zs room matches 6 run fill -24 201 6 -24 202 6 minecraft:sandstone
execute if score #zs room matches 6 run fill -24 203 6 -24 203 6 minecraft:red_sand
execute if score #zs room matches 6 run fill -34 201 7 -34 202 10 minecraft:sandstone
execute if score #zs room matches 6 run fill -34 203 7 -34 203 10 minecraft:red_sand
execute if score #zs room matches 6 run fill -35 201 10 -35 202 11 minecraft:sandstone
execute if score #zs room matches 6 run fill -35 203 10 -35 203 11 minecraft:red_sand
execute if score #zs room matches 6 run fill -36 201 11 -36 202 12 minecraft:sandstone
execute if score #zs room matches 6 run fill -36 203 11 -36 203 12 minecraft:red_sand
execute if score #zs room matches 6 run fill -39 201 12 -37 202 12 minecraft:sandstone
execute if score #zs room matches 6 run fill -39 203 12 -37 203 12 minecraft:red_sand
execute if score #zs room matches 6 run fill -5 201 14 -2 202 22 minecraft:sandstone
execute if score #zs room matches 6 run fill -5 203 14 -2 203 22 minecraft:red_sand
execute if score #zs room matches 6 run fill -8 201 15 -6 202 21 minecraft:sandstone
execute if score #zs room matches 6 run fill -8 203 15 -6 203 21 minecraft:red_sand
execute if score #zs room matches 6 run fill -9 201 17 -9 202 19 minecraft:sandstone
execute if score #zs room matches 6 run fill -9 203 17 -9 203 19 minecraft:red_sand
execute if score #zs room matches 6 run fill -7 201 22 -6 202 22 minecraft:sandstone
execute if score #zs room matches 6 run fill -7 203 22 -6 203 22 minecraft:red_sand
execute if score #zs room matches 6 run fill -5 201 23 -3 202 23 minecraft:sandstone
execute if score #zs room matches 6 run fill -5 203 23 -3 203 23 minecraft:red_sand
execute if score #zs room matches 6 run fill -8 201 25 -8 202 27 minecraft:sandstone
execute if score #zs room matches 6 run fill -8 203 25 -8 203 27 minecraft:red_sand
execute if score #zs room matches 6 run fill -9 201 30 -5 202 30 minecraft:sandstone
execute if score #zs room matches 6 run fill -9 203 30 -5 203 30 minecraft:red_sand
execute if score #zs room matches 6 run fill -10 201 31 -10 202 31 minecraft:sandstone
execute if score #zs room matches 6 run fill -10 203 31 -10 203 31 minecraft:red_sand
execute if score #zs room matches 6 run fill -4 201 31 -4 202 31 minecraft:sandstone
execute if score #zs room matches 6 run fill -4 203 31 -4 203 31 minecraft:red_sand
execute if score #zs room matches 6 run fill -11 201 32 -11 202 36 minecraft:sandstone
execute if score #zs room matches 6 run fill -11 203 32 -11 203 36 minecraft:red_sand
execute if score #zs room matches 6 run fill -10 201 37 -10 202 37 minecraft:sandstone
execute if score #zs room matches 6 run fill -10 203 37 -10 203 37 minecraft:red_sand
execute if score #zs room matches 6 run fill -9 201 38 -8 202 38 minecraft:sandstone
execute if score #zs room matches 6 run fill -9 203 38 -8 203 38 minecraft:red_sand
execute if score #zs room matches 6 run fill -32 201 1 -31 203 1 minecraft:sandstone
execute if score #zs room matches 6 run fill -32 204 1 -31 204 1 minecraft:red_sand
execute if score #zs room matches 6 run fill -23 201 1 -23 203 4 minecraft:sandstone
execute if score #zs room matches 6 run fill -23 204 1 -23 204 4 minecraft:red_sand
execute if score #zs room matches 6 run fill -31 201 2 -31 203 2 minecraft:sandstone
execute if score #zs room matches 6 run fill -31 204 2 -31 204 2 minecraft:red_sand
execute if score #zs room matches 6 run fill -24 201 3 -24 203 5 minecraft:sandstone
execute if score #zs room matches 6 run fill -24 204 3 -24 204 5 minecraft:red_sand
execute if score #zs room matches 6 run fill -25 201 4 -25 203 4 minecraft:sandstone
execute if score #zs room matches 6 run fill -25 204 4 -25 204 4 minecraft:red_sand
execute if score #zs room matches 6 run fill -39 201 5 -37 203 11 minecraft:sandstone
execute if score #zs room matches 6 run fill -39 204 5 -37 204 11 minecraft:red_sand
execute if score #zs room matches 6 run fill -26 201 5 -26 203 6 minecraft:sandstone
execute if score #zs room matches 6 run fill -26 204 5 -26 204 6 minecraft:red_sand
execute if score #zs room matches 6 run fill -36 201 6 -36 203 10 minecraft:sandstone
execute if score #zs room matches 6 run fill -36 204 6 -36 204 10 minecraft:red_sand
execute if score #zs room matches 6 run fill -35 201 7 -35 203 9 minecraft:sandstone
execute if score #zs room matches 6 run fill -35 204 7 -35 204 9 minecraft:red_sand
execute if score #zs room matches 6 run fill -9 201 26 -9 203 26 minecraft:sandstone
execute if score #zs room matches 6 run fill -9 204 26 -9 204 26 minecraft:red_sand
execute if score #zs room matches 6 run fill -9 201 31 -5 203 31 minecraft:sandstone
execute if score #zs room matches 6 run fill -9 204 31 -5 204 31 minecraft:red_sand
execute if score #zs room matches 6 run fill -10 201 32 -9 203 32 minecraft:sandstone
execute if score #zs room matches 6 run fill -10 204 32 -9 204 32 minecraft:red_sand
execute if score #zs room matches 6 run fill -5 201 32 -4 203 32 minecraft:sandstone
execute if score #zs room matches 6 run fill -5 204 32 -4 204 32 minecraft:red_sand
execute if score #zs room matches 6 run fill -10 201 33 -10 203 36 minecraft:sandstone
execute if score #zs room matches 6 run fill -10 204 33 -10 204 36 minecraft:red_sand
execute if score #zs room matches 6 run fill -4 201 33 -4 203 38 minecraft:sandstone
execute if score #zs room matches 7 run fill -4 204 33 -4 204 38 minecraft:red_sand
execute if score #zs room matches 7 run fill -3 201 35 -2 203 38 minecraft:sandstone
execute if score #zs room matches 7 run fill -3 204 35 -2 204 38 minecraft:red_sand
execute if score #zs room matches 7 run fill -9 201 36 -9 203 37 minecraft:sandstone
execute if score #zs room matches 7 run fill -9 204 36 -9 204 37 minecraft:red_sand
execute if score #zs room matches 7 run fill -5 201 36 -5 203 38 minecraft:sandstone
execute if score #zs room matches 7 run fill -5 204 36 -5 204 38 minecraft:red_sand
execute if score #zs room matches 7 run fill -8 201 37 -6 203 37 minecraft:sandstone
execute if score #zs room matches 7 run fill -8 204 37 -6 204 37 minecraft:red_sand
execute if score #zs room matches 7 run fill -7 201 38 -6 203 38 minecraft:sandstone
execute if score #zs room matches 7 run fill -7 204 38 -6 204 38 minecraft:red_sand
execute if score #zs room matches 7 run fill -26 201 7 -26 203 7 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -26 204 7 -26 204 7 minecraft:red_sand
execute if score #zs room matches 7 run fill -9 201 25 -9 203 25 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -9 204 25 -9 204 25 minecraft:red_sand
execute if score #zs room matches 7 run fill -9 201 27 -9 203 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -9 204 27 -9 204 27 minecraft:red_sand
execute if score #zs room matches 7 run fill -30 201 1 -24 204 2 minecraft:sandstone
execute if score #zs room matches 7 run fill -30 205 1 -24 205 2 minecraft:red_sand
execute if score #zs room matches 7 run fill -27 201 3 -25 204 3 minecraft:sandstone
execute if score #zs room matches 7 run fill -27 205 3 -25 205 3 minecraft:red_sand
execute if score #zs room matches 7 run fill -27 201 4 -26 204 4 minecraft:sandstone
execute if score #zs room matches 7 run fill -27 205 4 -26 205 4 minecraft:red_sand
execute if score #zs room matches 7 run fill -27 201 5 -27 204 6 minecraft:sandstone
execute if score #zs room matches 7 run fill -27 205 5 -27 205 6 minecraft:red_sand
execute if score #zs room matches 7 run fill -10 201 26 -10 204 26 minecraft:sandstone
execute if score #zs room matches 7 run fill -10 205 26 -10 205 26 minecraft:red_sand
execute if score #zs room matches 7 run fill -8 201 32 -6 204 36 minecraft:sandstone
execute if score #zs room matches 7 run fill -8 205 32 -6 205 36 minecraft:red_sand
execute if score #zs room matches 7 run fill -9 201 33 -9 204 35 minecraft:sandstone
execute if score #zs room matches 7 run fill -9 205 33 -9 205 35 minecraft:red_sand
execute if score #zs room matches 7 run fill -5 201 33 -5 204 35 minecraft:sandstone
execute if score #zs room matches 7 run fill -5 205 33 -5 205 35 minecraft:red_sand
execute if score #zs room matches 7 run fill -27 201 7 -27 204 7 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -27 205 7 -27 205 7 minecraft:red_sand
execute if score #zs room matches 7 run fill -10 201 27 -10 204 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -10 205 27 -10 205 27 minecraft:red_sand
execute if score #zs room matches 7 run fill -10 201 25 -10 204 25 minecraft:terracotta
execute if score #zs room matches 7 run fill -10 205 25 -10 205 25 minecraft:red_sand
execute if score #zs room matches 7 run fill -32 201 3 -28 205 3 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -32 206 3 -28 206 3 minecraft:red_sand
execute if score #zs room matches 7 run fill -32 201 4 -31 205 8 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -32 206 4 -31 206 8 minecraft:red_sand
execute if score #zs room matches 7 run fill -30 201 8 -28 205 8 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -30 206 8 -28 206 8 minecraft:red_sand
execute if score #zs room matches 7 run fill -17 201 25 -13 205 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -17 206 25 -13 206 27 minecraft:red_sand
execute if score #zs room matches 7 run fill -12 201 26 -11 205 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -12 206 26 -11 206 29 minecraft:red_sand
execute if score #zs room matches 7 run fill -15 201 28 -13 205 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -15 206 28 -13 206 29 minecraft:red_sand
execute if score #zs room matches 7 run fill -30 201 4 -28 205 7 minecraft:terracotta
execute if score #zs room matches 7 run fill -30 206 4 -28 206 7 minecraft:red_sand
execute if score #zs room matches 7 run fill -12 201 25 -11 205 25 minecraft:terracotta
execute if score #zs room matches 7 run fill -12 206 25 -11 206 25 minecraft:red_sand
execute if score #zs room matches 7 run fill -17 201 28 -16 205 29 minecraft:terracotta
execute if score #zs room matches 7 run fill -17 206 28 -16 206 29 minecraft:red_sand
execute if score #zs room matches 7 run fill -5 201 26 -5 207 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -5 208 26 -5 208 27 minecraft:red_sand
execute if score #zs room matches 7 run fill -6 201 27 -6 207 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -6 208 27 -6 208 27 minecraft:red_sand
execute if score #zs room matches 7 run fill -4 201 27 -4 207 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -4 208 27 -4 208 27 minecraft:red_sand
execute if score #zs room matches 7 run fill -5 201 28 -5 207 28 minecraft:terracotta
execute if score #zs room matches 7 run fill -5 208 28 -5 208 28 minecraft:red_sand
execute if score #zs room matches 7 run fill -22 201 1 -22 209 1 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -22 210 1 -22 210 1 minecraft:red_sand
execute if score #zs room matches 7 run fill -3 201 34 -2 209 34 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -3 210 34 -2 210 34 minecraft:red_sand
execute if score #zs room matches 7 run fill -21 201 1 -20 209 1 minecraft:terracotta
execute if score #zs room matches 7 run fill -21 210 1 -20 210 1 minecraft:red_sand
execute if score #zs room matches 7 run fill -3 201 32 -2 209 33 minecraft:terracotta
execute if score #zs room matches 7 run fill -3 210 32 -2 210 33 minecraft:red_sand
execute if score #zs room matches 7 positioned -3 203 24 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned -36 203 13 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 7 positioned -28 203 11 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned -16 203 15 run function rlk:room/prop/sd_rock
execute if score #zs room matches 7 positioned -27 203 16 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 7 positioned -2 203 8 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned -4 204 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -5 205 37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -21 203 8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -8 203 7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -2 203 5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -23 205 3 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -9 203 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -15 207 28 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -18 203 22 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -19 203 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -27 206 2 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -35 203 17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -30 207 7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -38 203 13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -11 203 31 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -32 203 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -10 203 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -9 203 21 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -7 204 15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -22 203 17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 run setblock -20 211 1 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -3 211 32 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -3 211 34 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -2 211 32 minecraft:dead_bush keep
return 8
