# 구역 건설 (normal11_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -20 -41 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -1 -41 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -19 -41 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -41 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:red_sand
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -40 201 -20 -22 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -40 201 -19 -22 208 -1 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -19 -22 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 0 -21 200 19 minecraft:red_sand
execute if score #zs room matches 3 run fill -40 201 0 -40 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -39 201 19 -21 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill -39 201 0 -21 208 18 minecraft:air
execute if score #zs room matches 4 run fill -39 209 0 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 0 -1 200 19 minecraft:red_sand
execute if score #zs room matches 4 run fill -1 201 0 -1 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill -20 201 0 -2 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill -20 201 19 -2 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill -20 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 5 run fill -20 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -36 200 15 -35 200 16 minecraft:sandstone
execute if score #zs room matches 5 run fill -26 200 -4 -24 200 -3 minecraft:sand
execute if score #zs room matches 5 run fill -13 200 2 -10 200 3 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -33 200 -8 -31 200 -5 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill -56 200 -8 -55 200 -6 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill -35 200 -4 -31 200 -2 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -34 200 -1 -30 200 0 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill -7 200 3 -3 200 5 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill -34 200 13 -31 200 14 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -10 200 5 -9 200 6 minecraft:sandstone
execute if score #zs room matches 5 run fill -38 200 8 -36 200 11 minecraft:sandstone
execute if score #zs room matches 5 run fill -33 200 0 -32 200 2 minecraft:sandstone
execute if score #zs room matches 5 run fill -60 201 -8 -60 201 -3 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill -60 207 -14 -60 209 -14 minecraft:sandstone
execute if score #zs room matches 5 run fill -60 209 -7 -60 210 -2 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill -60 209 -10 -60 210 -6 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -60 201 -6 -60 203 -6 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -60 201 -6 -60 203 -5 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -50 207 -20 -45 210 -20 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill -49 204 -20 -47 206 -20 minecraft:sandstone
execute if score #zs room matches 5 run fill -60 207 -20 -57 207 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -50 208 -20 -47 209 -20 minecraft:cut_sandstone
execute if score #zs room matches 6 run fill -49 204 -20 -47 206 -20 minecraft:sandstone
execute if score #zs room matches 6 run fill -50 204 -20 -50 205 -20 minecraft:orange_terracotta
execute if score #zs room matches 6 run fill -60 203 -1 -55 203 -1 minecraft:terracotta
execute if score #zs room matches 6 run fill -46 209 -1 -43 210 -1 minecraft:cut_sandstone
execute if score #zs room matches 6 run fill -47 203 -1 -43 206 -1 minecraft:red_sandstone
execute if score #zs room matches 6 run fill -21 202 -13 -21 204 -9 minecraft:terracotta
execute if score #zs room matches 6 run fill -21 204 -9 -21 207 -4 minecraft:terracotta
execute if score #zs room matches 6 run fill -21 202 -11 -21 202 -8 minecraft:chiseled_sandstone
execute if score #zs room matches 6 run fill -39 201 -20 -35 203 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill -40 204 -20 -39 207 -20 minecraft:sandstone
execute if score #zs room matches 6 run fill -36 204 -20 -33 205 -20 minecraft:red_sandstone
execute if score #zs room matches 6 run fill -25 210 -20 -25 210 -20 minecraft:red_sandstone
execute if score #zs room matches 6 run fill -39 204 -20 -34 207 -20 minecraft:sandstone
execute if score #zs room matches 6 run fill -32 210 -20 -30 210 -20 minecraft:sandstone
execute if score #zs room matches 6 run fill -40 201 12 -40 204 16 minecraft:sandstone
execute if score #zs room matches 6 run fill -40 210 3 -40 210 7 minecraft:sandstone
execute if score #zs room matches 6 run fill -40 204 11 -40 206 11 minecraft:cut_sandstone
execute if score #zs room matches 6 run fill -40 206 2 -40 207 3 minecraft:red_sandstone
execute if score #zs room matches 6 run fill -40 209 14 -40 210 15 minecraft:cut_sandstone
execute if score #zs room matches 6 run fill -32 210 19 -31 210 19 minecraft:sandstone
execute if score #zs room matches 6 run fill -28 210 19 -27 210 19 minecraft:cut_sandstone
execute if score #zs room matches 6 run fill -32 210 19 -27 210 19 minecraft:orange_terracotta
execute if score #zs room matches 6 run fill -1 208 15 -1 210 15 minecraft:sandstone
execute if score #zs room matches 6 run fill -1 203 15 -1 203 18 minecraft:sandstone
execute if score #zs room matches 6 run fill -1 208 14 -1 210 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill -13 205 0 -11 205 0 minecraft:sandstone
execute if score #zs room matches 6 run fill -13 209 0 -13 210 0 minecraft:terracotta
execute if score #zs room matches 6 run fill -7 205 0 -7 206 0 minecraft:terracotta
execute if score #zs room matches 6 run fill -12 201 19 -7 201 19 minecraft:sandstone
execute if score #zs room matches 6 run fill -10 207 19 -9 210 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill -15 203 19 -11 203 19 minecraft:orange_terracotta
execute if score #zs room matches 6 run fill -20 208 19 -20 210 19 minecraft:sandstone
execute if score #zs room matches 6 run fill -4 205 19 -2 205 19 minecraft:chiseled_sandstone
execute if score #zs room matches 6 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -20 -41 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -1 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -19 -41 210 -2 minecraft:air
execute if score #zs room matches 6 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -19 -22 210 -1 minecraft:air
execute if score #zs room matches 6 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 0 -21 210 18 minecraft:air
execute if score #zs room matches 6 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 6 run fill -37 201 -19 -37 201 -14 minecraft:red_sand
execute if score #zs room matches 6 run fill -45 201 -17 -44 201 -14 minecraft:red_sand
execute if score #zs room matches 6 run fill -46 201 -16 -46 201 -14 minecraft:red_sand
execute if score #zs room matches 6 run fill -43 201 -16 -43 201 -14 minecraft:red_sand
execute if score #zs room matches 6 run fill -47 201 -14 -47 201 -14 minecraft:red_sand
execute if score #zs room matches 6 run fill -42 201 -14 -41 201 -14 minecraft:red_sand
execute if score #zs room matches 6 run fill -48 201 -13 -48 201 -11 minecraft:red_sand
execute if score #zs room matches 6 run fill -40 201 -13 -40 201 -10 minecraft:red_sand
execute if score #zs room matches 6 run fill -36 201 -13 -36 201 -13 minecraft:red_sand
execute if score #zs room matches 6 run fill -35 201 -12 -35 201 -12 minecraft:red_sand
execute if score #zs room matches 6 run fill -39 201 -10 -38 201 -10 minecraft:red_sand
execute if score #zs room matches 6 run fill -48 201 -8 -48 201 -6 minecraft:red_sand
execute if score #zs room matches 6 run fill -49 201 -7 -49 201 -7 minecraft:red_sand
execute if score #zs room matches 6 run fill -47 201 -5 -41 201 -5 minecraft:red_sand
execute if score #zs room matches 6 run fill -49 201 -4 -48 201 -3 minecraft:red_sand
execute if score #zs room matches 6 run fill -42 201 -4 -41 201 -3 minecraft:red_sand
execute if score #zs room matches 6 run fill -48 201 -2 -46 201 -2 minecraft:red_sand
execute if score #zs room matches 6 run fill -44 201 -2 -42 201 -2 minecraft:red_sand
execute if score #zs room matches 6 run fill -27 201 1 -25 201 5 minecraft:red_sand
execute if score #zs room matches 6 run fill -20 201 1 -17 201 1 minecraft:red_sand
execute if score #zs room matches 6 run fill -29 201 2 -28 201 6 minecraft:red_sand
execute if score #zs room matches 6 run fill -24 201 2 -23 201 12 minecraft:red_sand
execute if score #zs room matches 6 run fill -21 201 2 -20 201 2 minecraft:red_sand
execute if score #zs room matches 6 run fill -17 201 2 -17 201 5 minecraft:red_sand
execute if score #zs room matches 6 run fill -30 201 3 -30 201 11 minecraft:red_sand
execute if score #zs room matches 6 run fill -22 201 3 -22 201 4 minecraft:red_sand
execute if score #zs room matches 6 run fill -31 201 4 -31 201 10 minecraft:red_sand
execute if score #zs room matches 6 run fill -32 201 6 -32 201 8 minecraft:red_sand
execute if score #zs room matches 6 run fill -26 201 6 -25 201 6 minecraft:red_sand
execute if score #zs room matches 6 run fill -16 201 6 -13 201 6 minecraft:red_sand
execute if score #zs room matches 6 run fill -29 201 7 -29 201 12 minecraft:red_sand
execute if score #zs room matches 6 run fill -25 201 7 -25 201 12 minecraft:red_sand
execute if score #zs room matches 6 run fill -13 201 7 -13 201 8 minecraft:red_sand
execute if score #zs room matches 6 run fill -28 201 8 -28 201 12 minecraft:red_sand
execute if score #zs room matches 6 run fill -26 201 8 -26 201 12 minecraft:red_sand
execute if score #zs room matches 6 run fill -22 201 8 -22 201 12 minecraft:red_sand
execute if score #zs room matches 6 run fill -14 201 8 -14 201 9 minecraft:red_sand
execute if score #zs room matches 6 run fill -4 201 8 -2 201 9 minecraft:red_sand
execute if score #zs room matches 6 run fill -27 201 9 -27 201 12 minecraft:red_sand
execute if score #zs room matches 6 run fill -5 201 9 -5 201 12 minecraft:red_sand
execute if score #zs room matches 6 run fill -21 201 10 -20 201 12 minecraft:red_sand
execute if score #zs room matches 6 run fill -16 201 10 -15 201 10 minecraft:red_sand
execute if score #zs room matches 6 run fill -6 201 10 -6 201 12 minecraft:red_sand
execute if score #zs room matches 6 run fill -19 201 11 -16 201 11 minecraft:red_sand
execute if score #zs room matches 6 run fill -19 201 12 -19 201 12 minecraft:red_sand
execute if score #zs room matches 6 run fill -4 201 12 -2 201 12 minecraft:red_sand
execute if score #zs room matches 6 run fill -42 201 -19 -38 201 -17 minecraft:sandstone
execute if score #zs room matches 6 run fill -42 202 -19 -38 202 -17 minecraft:red_sand
execute if score #zs room matches 6 run fill -43 201 -17 -43 201 -17 minecraft:sandstone
execute if score #zs room matches 6 run fill -43 202 -17 -43 202 -17 minecraft:red_sand
execute if score #zs room matches 6 run fill -42 201 -16 -41 201 -15 minecraft:sandstone
execute if score #zs room matches 6 run fill -42 202 -16 -41 202 -15 minecraft:red_sand
execute if score #zs room matches 6 run fill -38 201 -16 -38 201 -14 minecraft:sandstone
execute if score #zs room matches 6 run fill -38 202 -16 -38 202 -14 minecraft:red_sand
execute if score #zs room matches 6 run fill -40 201 -14 -40 201 -14 minecraft:sandstone
execute if score #zs room matches 6 run fill -40 202 -14 -40 202 -14 minecraft:red_sand
execute if score #zs room matches 6 run fill -39 201 -13 -39 201 -11 minecraft:sandstone
execute if score #zs room matches 6 run fill -39 202 -13 -39 202 -11 minecraft:red_sand
execute if score #zs room matches 6 run fill -37 201 -13 -37 201 -12 minecraft:sandstone
execute if score #zs room matches 6 run fill -37 202 -13 -37 202 -12 minecraft:red_sand
execute if score #zs room matches 6 run fill -49 201 -12 -49 201 -12 minecraft:sandstone
execute if score #zs room matches 6 run fill -49 202 -12 -49 202 -12 minecraft:red_sand
execute if score #zs room matches 6 run fill -36 201 -12 -36 201 -12 minecraft:sandstone
execute if score #zs room matches 6 run fill -36 202 -12 -36 202 -12 minecraft:red_sand
execute if score #zs room matches 6 run fill -38 201 -11 -38 201 -11 minecraft:sandstone
execute if score #zs room matches 6 run fill -38 202 -11 -38 202 -11 minecraft:red_sand
execute if score #zs room matches 6 run fill -48 201 -5 -48 201 -5 minecraft:sandstone
execute if score #zs room matches 6 run fill -48 202 -5 -48 202 -5 minecraft:red_sand
execute if score #zs room matches 6 run fill -47 201 -4 -43 201 -3 minecraft:sandstone
execute if score #zs room matches 6 run fill -47 202 -4 -43 202 -3 minecraft:red_sand
execute if score #zs room matches 6 run fill -45 201 -2 -45 201 -2 minecraft:sandstone
execute if score #zs room matches 6 run fill -45 202 -2 -45 202 -2 minecraft:red_sand
execute if score #zs room matches 6 run fill -19 201 2 -18 201 3 minecraft:sandstone
execute if score #zs room matches 6 run fill -19 202 2 -18 202 3 minecraft:red_sand
execute if score #zs room matches 6 run fill -21 201 3 -20 201 3 minecraft:sandstone
execute if score #zs room matches 6 run fill -21 202 3 -20 202 3 minecraft:red_sand
execute if score #zs room matches 6 run fill -21 201 4 -21 201 9 minecraft:sandstone
execute if score #zs room matches 6 run fill -21 202 4 -21 202 9 minecraft:red_sand
execute if score #zs room matches 6 run fill -18 201 4 -18 201 5 minecraft:sandstone
execute if score #zs room matches 6 run fill -18 202 4 -18 202 5 minecraft:red_sand
execute if score #zs room matches 6 run fill -22 201 5 -22 201 7 minecraft:sandstone
execute if score #zs room matches 6 run fill -22 202 5 -22 202 7 minecraft:red_sand
execute if score #zs room matches 7 run fill -17 201 6 -17 201 6 minecraft:sandstone
execute if score #zs room matches 7 run fill -17 202 6 -17 202 6 minecraft:red_sand
execute if score #zs room matches 7 run fill -16 201 7 -14 201 7 minecraft:sandstone
execute if score #zs room matches 7 run fill -16 202 7 -14 202 7 minecraft:red_sand
execute if score #zs room matches 7 run fill -15 201 8 -15 201 9 minecraft:sandstone
execute if score #zs room matches 7 run fill -15 202 8 -15 202 9 minecraft:red_sand
execute if score #zs room matches 7 run fill -20 201 9 -16 201 9 minecraft:sandstone
execute if score #zs room matches 7 run fill -20 202 9 -16 202 9 minecraft:red_sand
execute if score #zs room matches 7 run fill -19 201 10 -17 201 10 minecraft:sandstone
execute if score #zs room matches 7 run fill -19 202 10 -17 202 10 minecraft:red_sand
execute if score #zs room matches 7 run fill -4 201 10 -2 201 11 minecraft:sandstone
execute if score #zs room matches 7 run fill -4 202 10 -2 202 11 minecraft:red_sand
execute if score #zs room matches 7 run fill -49 201 -11 -49 201 -11 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -49 202 -11 -49 202 -11 minecraft:red_sand
execute if score #zs room matches 7 run fill -49 201 -13 -49 201 -13 minecraft:terracotta
execute if score #zs room matches 7 run fill -49 202 -13 -49 202 -13 minecraft:red_sand
execute if score #zs room matches 7 run fill -40 201 -16 -39 202 -15 minecraft:sandstone
execute if score #zs room matches 7 run fill -40 203 -16 -39 203 -15 minecraft:red_sand
execute if score #zs room matches 7 run fill -39 201 -14 -39 202 -14 minecraft:sandstone
execute if score #zs room matches 7 run fill -39 203 -14 -39 203 -14 minecraft:red_sand
execute if score #zs room matches 7 run fill -38 201 -13 -38 202 -12 minecraft:sandstone
execute if score #zs room matches 7 run fill -38 203 -13 -38 203 -12 minecraft:red_sand
execute if score #zs room matches 7 run fill -20 201 4 -19 202 8 minecraft:sandstone
execute if score #zs room matches 7 run fill -20 203 4 -19 203 8 minecraft:red_sand
execute if score #zs room matches 7 run fill -18 201 6 -18 202 8 minecraft:sandstone
execute if score #zs room matches 7 run fill -18 203 6 -18 203 8 minecraft:red_sand
execute if score #zs room matches 7 run fill -17 201 7 -17 202 8 minecraft:sandstone
execute if score #zs room matches 7 run fill -17 203 7 -17 203 8 minecraft:red_sand
execute if score #zs room matches 7 run fill -16 201 8 -16 202 8 minecraft:sandstone
execute if score #zs room matches 7 run fill -16 203 8 -16 203 8 minecraft:red_sand
execute if score #zs room matches 7 run fill -57 201 -15 -52 202 -13 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -57 203 -15 -52 203 -13 minecraft:red_sand
execute if score #zs room matches 7 run fill -57 201 -12 -55 202 -11 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -57 203 -12 -55 203 -11 minecraft:red_sand
execute if score #zs room matches 7 run fill -51 201 -12 -50 202 -11 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -51 203 -12 -50 203 -11 minecraft:red_sand
execute if score #zs room matches 7 run fill -51 201 -15 -50 202 -13 minecraft:terracotta
execute if score #zs room matches 7 run fill -51 203 -15 -50 203 -13 minecraft:red_sand
execute if score #zs room matches 7 run fill -54 201 -12 -52 202 -9 minecraft:terracotta
execute if score #zs room matches 7 run fill -54 203 -12 -52 203 -9 minecraft:red_sand
execute if score #zs room matches 7 run fill -57 201 -10 -55 202 -9 minecraft:terracotta
execute if score #zs room matches 7 run fill -57 203 -10 -55 203 -9 minecraft:red_sand
execute if score #zs room matches 7 run fill -51 201 -10 -50 202 -9 minecraft:terracotta
execute if score #zs room matches 7 run fill -51 203 -10 -50 203 -9 minecraft:red_sand
execute if score #zs room matches 7 run fill -27 201 6 -27 206 8 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -27 207 6 -27 207 8 minecraft:red_sand
execute if score #zs room matches 7 run fill -26 201 7 -26 206 7 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -26 207 7 -26 207 7 minecraft:red_sand
execute if score #zs room matches 7 run fill -38 201 -6 -37 206 -5 minecraft:terracotta
execute if score #zs room matches 7 run fill -38 207 -6 -37 207 -5 minecraft:red_sand
execute if score #zs room matches 7 run fill -28 201 7 -28 206 7 minecraft:terracotta
execute if score #zs room matches 7 run fill -28 207 7 -28 207 7 minecraft:red_sand
execute if score #zs room matches 7 run fill -45 201 -19 -43 207 -19 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -45 208 -19 -43 208 -19 minecraft:red_sand
execute if score #zs room matches 7 run fill -48 201 -18 -46 207 -18 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -48 208 -18 -46 208 -18 minecraft:red_sand
execute if score #zs room matches 7 run fill -37 201 -11 -36 207 -10 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -37 208 -11 -36 208 -10 minecraft:red_sand
execute if score #zs room matches 7 run fill -50 201 -6 -49 207 -5 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -50 208 -6 -49 208 -5 minecraft:red_sand
execute if score #zs room matches 7 run fill -8 201 7 -8 207 7 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -8 208 7 -8 208 7 minecraft:red_sand
execute if score #zs room matches 7 run fill -13 201 9 -13 207 9 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill -13 208 9 -13 208 9 minecraft:red_sand
execute if score #zs room matches 7 run fill -48 201 -19 -46 207 -19 minecraft:terracotta
execute if score #zs room matches 7 run fill -48 208 -19 -46 208 -19 minecraft:red_sand
execute if score #zs room matches 7 run fill -45 201 -18 -43 207 -18 minecraft:terracotta
execute if score #zs room matches 7 run fill -45 208 -18 -43 208 -18 minecraft:red_sand
execute if score #zs room matches 7 run fill -9 201 8 -7 207 8 minecraft:terracotta
execute if score #zs room matches 7 run fill -9 208 8 -7 208 8 minecraft:red_sand
execute if score #zs room matches 7 run fill -12 201 9 -12 207 10 minecraft:terracotta
execute if score #zs room matches 7 run fill -12 208 9 -12 208 10 minecraft:red_sand
execute if score #zs room matches 7 run fill -8 201 9 -8 207 9 minecraft:terracotta
execute if score #zs room matches 7 run fill -8 208 9 -8 208 9 minecraft:red_sand
execute if score #zs room matches 7 run fill -13 201 10 -13 207 10 minecraft:terracotta
execute if score #zs room matches 7 run fill -13 208 10 -13 208 10 minecraft:red_sand
execute if score #zs room matches 7 positioned -33 201 -1 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned -55 204 -9 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 7 positioned -29 201 -1 run function rlk:room/prop/sd_pots
execute if score #zs room matches 7 positioned -35 201 5 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned -19 203 10 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned -3 201 5 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned -27 201 14 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned -46 201 -12 run function rlk:room/prop/sd_rock
execute if score #zs room matches 7 positioned -37 201 9 run function rlk:room/prop/sd_pots
execute if score #zs room matches 7 positioned -33 201 11 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned -22 201 -7 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 7 positioned -39 201 -3 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned -9 201 12 run function rlk:room/prop/sd_rock
execute if score #zs room matches 7 positioned -31 201 13 run function rlk:room/prop/sd_rock
execute if score #zs room matches 7 positioned -23 202 3 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned -39 201 2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -14 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -31 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -25 201 -3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -47 201 -15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -14 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -7 201 17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -24 201 -17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -48 202 -12 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -55 201 -16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -36 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -34 201 15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -28 202 12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -29 201 -16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -35 201 3 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -34 201 11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -22 201 -16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -37 202 -16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -59 201 -10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -36 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -21 203 5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -15 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -51 204 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -38 203 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -12 201 14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -30 201 -8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -44 202 -5 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 run setblock -50 209 -6 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -50 209 -5 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -48 209 -19 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -47 209 -19 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -45 209 -19 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -44 209 -18 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -37 209 -10 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -36 209 -11 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -27 208 7 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -27 208 8 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -8 209 7 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -8 209 8 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -8 209 9 minecraft:dead_bush keep
execute if score #zs room matches 8 positioned -20 204 5 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned -38 204 -13 run function rlk:room/prop/sd_obelisk
return 8
