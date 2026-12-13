# 구역 건설 (normal1_4, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -40 39 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -39 39 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -39 39 209 -21 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -1 39 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -20 39 208 -2 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -20 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 40 200 -40 59 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 59 201 -40 59 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 -40 58 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 40 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 -1 58 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 -20 58 208 -2 minecraft:air
execute if score #zs room matches 1 run fill 40 209 -20 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 55 200 -24 57 200 -22 minecraft:sand
execute if score #zs room matches 1 run fill 25 200 -19 27 200 -16 minecraft:sand
execute if score #zs room matches 1 run fill 53 200 -16 54 200 -14 minecraft:sand
execute if score #zs room matches 1 run fill 22 200 -36 24 200 -35 minecraft:sandstone
execute if score #zs room matches 1 run fill 36 200 -10 39 200 -9 minecraft:sand
execute if score #zs room matches 1 run fill 43 200 -18 46 200 -16 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 200 -34 25 200 -31 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 20 207 -27 20 209 -22 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 20 201 -37 20 204 -33 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 20 201 -40 20 202 -39 minecraft:terracotta
execute if score #zs room matches 1 run fill 28 207 -40 28 207 -40 minecraft:sandstone
execute if score #zs room matches 1 run fill 37 209 -40 38 210 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 36 202 -40 39 203 -40 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 20 209 -20 20 209 -16 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 204 -7 20 206 -4 minecraft:terracotta
execute if score #zs room matches 1 run fill 20 203 -13 20 205 -9 minecraft:terracotta
execute if score #zs room matches 1 run fill 20 208 -6 20 210 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 202 -6 20 204 -4 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 20 209 -20 20 210 -15 minecraft:sandstone
execute if score #zs room matches 1 run fill 29 204 -1 32 206 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 24 208 -1 24 210 -1 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 25 202 -1 27 204 -1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 28 202 -1 28 202 -1 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 37 204 -1 39 205 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill 59 204 -35 59 204 -32 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 59 201 -30 59 204 -25 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 59 202 -27 59 203 -24 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 59 207 -26 59 210 -22 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 55 207 -40 57 207 -40 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 46 203 -40 51 203 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 43 204 -40 43 204 -40 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 49 203 -40 50 206 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 54 204 -40 58 204 -40 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 40 201 -40 41 202 -40 minecraft:sandstone
execute if score #zs room matches 1 run fill 59 202 -8 59 204 -7 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 59 207 -15 59 209 -10 minecraft:sandstone
execute if score #zs room matches 1 run fill 59 208 -18 59 210 -16 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 46 204 -1 50 204 -1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 58 208 -1 58 210 -1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 55 207 -1 57 207 -1 minecraft:terracotta
execute if score #zs room matches 1 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 -40 39 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 -39 39 210 -21 minecraft:air
execute if score #zs room matches 1 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 -20 39 210 -2 minecraft:air
execute if score #zs room matches 1 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 1 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 -20 58 210 -2 minecraft:air
execute if score #zs room matches 1 run fill 29 201 -39 29 201 -33 minecraft:red_sand
execute if score #zs room matches 1 run fill 31 201 -39 31 201 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill 49 201 -36 49 201 -34 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 -32 28 201 -32 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 -31 28 201 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 -31 48 201 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 -30 23 201 -30 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 -30 30 201 -30 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 -30 42 201 -30 minecraft:red_sand
execute if score #zs room matches 1 run fill 48 201 -30 48 201 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 -29 41 201 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 -28 34 201 -28 minecraft:red_sand
execute if score #zs room matches 1 run fill 47 201 -28 47 201 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 -27 33 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill 46 201 -27 46 201 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 -26 41 201 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill 45 201 -26 45 201 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill 36 201 -25 40 201 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 -25 44 201 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 -24 35 201 -20 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 -22 34 201 -20 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 -21 33 201 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 -15 26 201 -13 minecraft:red_sand
execute if score #zs room matches 1 run fill 50 201 -11 51 201 -9 minecraft:red_sand
execute if score #zs room matches 1 run fill 49 201 -10 49 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 -9 32 201 -8 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 -8 27 201 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 -8 34 201 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill 51 201 -8 51 201 -8 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 -7 28 201 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 -7 32 201 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 -7 35 201 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill 52 201 -7 58 201 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 -6 26 201 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 -6 34 201 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 57 201 -6 58 201 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 -4 25 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 -4 36 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 56 201 -3 56 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 57 201 -2 57 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 -39 30 201 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill 30 202 -39 30 202 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill 50 201 -35 50 201 -35 minecraft:sandstone
execute if score #zs room matches 1 run fill 50 202 -35 50 202 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill 29 201 -32 29 201 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill 29 202 -32 29 202 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill 43 201 -30 47 201 -30 minecraft:sandstone
execute if score #zs room matches 1 run fill 43 202 -30 47 202 -30 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 -29 22 201 -29 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 202 -29 22 202 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 -29 42 201 -29 minecraft:sandstone
execute if score #zs room matches 1 run fill 42 202 -29 42 202 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill 46 201 -29 47 201 -29 minecraft:sandstone
execute if score #zs room matches 1 run fill 46 202 -29 47 202 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 -28 41 201 -27 minecraft:sandstone
execute if score #zs room matches 1 run fill 35 202 -28 41 202 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill 45 201 -28 46 201 -28 minecraft:sandstone
execute if score #zs room matches 1 run fill 45 202 -28 46 202 -28 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 -27 34 201 -23 minecraft:sandstone
execute if score #zs room matches 1 run fill 34 202 -27 34 202 -23 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 -27 45 201 -27 minecraft:sandstone
execute if score #zs room matches 1 run fill 42 202 -27 45 202 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 -26 40 201 -26 minecraft:sandstone
execute if score #zs room matches 1 run fill 35 202 -26 40 202 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 -26 44 201 -26 minecraft:sandstone
execute if score #zs room matches 1 run fill 42 202 -26 44 202 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 -25 35 201 -25 minecraft:sandstone
execute if score #zs room matches 1 run fill 35 202 -25 35 202 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 -14 27 201 -14 minecraft:sandstone
execute if score #zs room matches 1 run fill 27 202 -14 27 202 -14 minecraft:red_sand
execute if score #zs room matches 1 run fill 50 201 -8 50 201 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill 50 202 -8 50 202 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 29 201 -7 31 201 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill 29 202 -7 31 202 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 51 201 -7 51 201 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill 51 202 -7 51 202 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 -6 28 201 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill 27 202 -6 28 202 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 -6 33 201 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill 32 202 -6 33 202 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 52 201 -6 56 201 -5 minecraft:sandstone
execute if score #zs room matches 1 run fill 52 202 -6 56 202 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 -4 26 201 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill 26 202 -4 26 202 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 -4 34 201 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill 34 202 -4 34 202 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 55 201 -4 56 201 -4 minecraft:sandstone
execute if score #zs room matches 1 run fill 55 202 -4 56 202 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill 55 201 -3 55 201 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill 55 202 -3 55 202 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 50 201 -36 50 201 -36 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 50 202 -36 50 202 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 -13 27 201 -13 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 27 202 -13 27 202 -13 minecraft:red_sand
execute if score #zs room matches 1 run fill 50 201 -34 50 201 -34 minecraft:terracotta
execute if score #zs room matches 1 run fill 50 202 -34 50 202 -34 minecraft:red_sand
execute if score #zs room matches 1 run fill 23 201 -29 23 201 -29 minecraft:terracotta
execute if score #zs room matches 1 run fill 23 202 -29 23 202 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 -15 27 201 -15 minecraft:terracotta
execute if score #zs room matches 1 run fill 27 202 -15 27 202 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill 43 201 -29 45 202 -29 minecraft:sandstone
execute if score #zs room matches 1 run fill 43 203 -29 45 203 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 -28 44 202 -28 minecraft:sandstone
execute if score #zs room matches 1 run fill 42 203 -28 44 203 -28 minecraft:red_sand
execute if score #zs room matches 1 run fill 51 201 -37 56 202 -37 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 51 203 -37 56 203 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill 54 201 -34 58 202 -31 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 54 203 -34 58 203 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill 51 201 -32 53 202 -31 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 51 203 -32 53 203 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 -28 26 202 -27 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 21 203 -28 26 203 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 -26 26 202 -25 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 24 203 -26 26 203 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 -17 32 202 -13 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 30 203 -17 32 203 -13 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 -14 29 202 -12 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 28 203 -14 29 203 -12 minecraft:red_sand
execute if score #zs room matches 1 run fill 57 201 -37 58 202 -35 minecraft:terracotta
execute if score #zs room matches 1 run fill 57 203 -37 58 203 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill 51 201 -36 56 202 -35 minecraft:terracotta
execute if score #zs room matches 1 run fill 51 203 -36 56 203 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill 51 201 -34 53 202 -33 minecraft:terracotta
execute if score #zs room matches 1 run fill 51 203 -34 53 203 -33 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 -26 23 202 -25 minecraft:terracotta
execute if score #zs room matches 1 run fill 21 203 -26 23 203 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 -17 29 202 -15 minecraft:terracotta
execute if score #zs room matches 1 run fill 28 203 -17 29 203 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 -12 32 202 -12 minecraft:terracotta
execute if score #zs room matches 1 run fill 30 203 -12 32 203 -12 minecraft:red_sand
execute if score #zs room matches 1 run fill 36 201 -7 37 206 -6 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 36 207 -7 37 207 -6 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 -6 35 206 -5 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 35 207 -6 35 207 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 36 201 -5 36 206 -5 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 36 207 -5 36 207 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 52 201 -4 53 207 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 52 208 -4 53 208 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 54 201 -4 54 207 -2 minecraft:terracotta
execute if score #zs room matches 1 run fill 54 208 -4 54 208 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 186 -40 47 199 -33 minecraft:sandstone
execute if score #zs room matches 1 run fill 33 186 -34 40 199 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill 42 186 -13 47 199 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill 34 186 -39 46 186 -34 minecraft:sandstone
execute if score #zs room matches 1 run fill 34 187 -39 46 188 -34 minecraft:sand
execute if score #zs room matches 1 run fill 34 189 -39 46 201 -34 minecraft:air
execute if score #zs room matches 1 run fill 34 186 -33 39 186 -32 minecraft:sandstone
execute if score #zs room matches 1 run fill 34 187 -33 39 188 -32 minecraft:sand
execute if score #zs room matches 1 run fill 34 189 -33 39 201 -32 minecraft:air
execute if score #zs room matches 1 run fill 43 186 -12 46 186 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill 43 187 -12 46 188 -2 minecraft:sand
execute if score #zs room matches 2 run fill 43 189 -12 46 201 -2 minecraft:air
execute if score #zs room matches 3 positioned 46 201 -19 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 4 positioned 38 203 -27 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 23 201 -20 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 6 positioned 49 201 -21 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned 46 203 -30 run function rlk:room/prop/sd_rock
execute if score #zs room matches 8 positioned 49 201 -13 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 9 positioned 53 201 -27 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 10 positioned 29 201 -11 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 10 positioned 39 201 -13 run function rlk:room/prop/sd_rock
execute if score #zs room matches 10 positioned 53 204 -34 run function rlk:room/prop/sd_rock
execute if score #zs room matches 10 positioned 55 201 -22 run function rlk:room/prop/sd_palm
execute if score #zs room matches 10 positioned 53 201 -21 run function rlk:room/prop/sd_palm
execute if score #zs room matches 10 positioned 47 201 -25 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 10 positioned 51 201 -19 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 10 positioned 31 202 -36 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 10 positioned 44 203 -27 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 40 201 -37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 39 201 -33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 38 201 -36 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 40 201 -38 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 28 201 -20 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 24 201 -6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 43 203 -26 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 33 202 -21 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 37 201 -16 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 30 203 -31 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 43 201 -15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 50 201 -26 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 57 201 -23 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 56 204 -37 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 43 203 -26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 33 202 -8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 42 204 -28 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 30 201 -28 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 33 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 57 201 -19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 45 201 -33 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 58 201 -38 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 36 202 -25 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 43 203 -26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 48 202 -29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 run setblock 37 208 -7 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 52 209 -2 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 54 209 -3 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 54 209 -2 minecraft:dead_bush keep
execute if score #zs room matches 11 positioned 58 204 -31 run function rlk:room/prop/sd_obelisk
return 11
