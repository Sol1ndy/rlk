# 구역 건설 (levelup4_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 0 19 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 1 19 208 19 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 19 209 19 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 39 18 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 20 18 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -19 38 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 38 209 -1 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 20 201 19 38 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 20 201 0 38 208 18 minecraft:air
execute if score #zs room matches 1 run fill 20 209 0 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 2 200 15 3 200 18 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 3 200 14 5 200 16 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 200 4 22 200 5 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 29 200 14 30 200 17 minecraft:sandstone
execute if score #zs room matches 1 run fill 5 200 16 7 200 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 10 200 24 13 200 27 minecraft:sand
execute if score #zs room matches 1 run fill 27 200 5 31 200 8 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 0 208 1 0 208 1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 0 202 8 0 205 10 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 0 204 10 0 204 14 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 11 201 0 15 201 0 minecraft:terracotta
execute if score #zs room matches 1 run fill 0 208 0 5 209 0 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 2 206 0 2 206 0 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 1 201 0 2 202 0 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 7 208 0 11 209 0 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 5 207 0 9 209 0 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 0 208 28 0 208 32 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 0 203 21 0 203 26 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 0 204 20 0 205 23 minecraft:terracotta
execute if score #zs room matches 1 run fill 0 201 34 0 201 37 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 208 30 0 208 32 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 19 201 21 19 202 25 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 202 25 19 203 25 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 19 203 25 19 206 25 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 19 209 21 19 210 25 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 19 208 20 19 209 21 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 15 209 39 15 210 39 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 15 201 39 16 202 39 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 7 208 39 9 208 39 minecraft:terracotta
execute if score #zs room matches 1 run fill 20 210 -20 20 210 -20 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 20 205 -14 20 208 -13 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 20 205 -11 20 207 -10 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 20 201 -15 20 204 -11 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 20 206 -6 20 208 -3 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 20 203 -11 20 204 -6 minecraft:sandstone
execute if score #zs room matches 1 run fill 39 201 -19 39 201 -16 minecraft:sandstone
execute if score #zs room matches 1 run fill 39 201 -6 39 201 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 39 207 -16 39 209 -12 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 39 207 -19 39 209 -17 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 39 209 -11 39 209 -8 minecraft:sandstone
execute if score #zs room matches 1 run fill 26 207 -20 27 209 -20 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 22 206 -20 23 208 -20 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 20 203 -20 23 206 -20 minecraft:terracotta
execute if score #zs room matches 1 run fill 32 210 -20 34 210 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 39 209 12 39 210 12 minecraft:terracotta
execute if score #zs room matches 1 run fill 39 205 6 39 205 8 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 39 209 12 39 210 17 minecraft:terracotta
execute if score #zs room matches 1 run fill 39 206 2 39 207 6 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 25 205 19 29 207 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 32 202 19 36 203 19 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 38 208 19 39 210 19 minecraft:sandstone
execute if score #zs room matches 1 run fill 25 205 19 26 206 19 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 1 19 210 19 minecraft:air
execute if score #zs room matches 1 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 20 18 210 38 minecraft:air
execute if score #zs room matches 1 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 -19 38 210 -1 minecraft:air
execute if score #zs room matches 1 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 20 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 20 210 0 38 210 18 minecraft:air
execute if score #zs room matches 1 run fill 34 201 -17 34 201 -16 minecraft:red_sand
execute if score #zs room matches 1 run fill 31 201 -16 33 201 -16 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 -16 37 201 -16 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 -15 32 201 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill 36 201 -15 38 201 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 -14 31 201 -14 minecraft:red_sand
execute if score #zs room matches 1 run fill 37 201 -14 38 201 -14 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 -13 26 201 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 38 201 -13 38 201 -9 minecraft:red_sand
execute if score #zs room matches 1 run fill 37 201 -10 37 201 -8 minecraft:red_sand
execute if score #zs room matches 1 run fill 36 201 -9 36 201 -8 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 -8 35 201 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 -5 34 201 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 -4 25 201 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 -4 33 201 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill 25 201 -3 26 201 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 -3 32 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 -2 31 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 2 6 201 2 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 3 1 201 3 minecraft:red_sand
execute if score #zs room matches 1 run fill 7 201 3 8 201 3 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 4 8 201 5 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 5 7 201 5 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 5 9 201 5 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 6 5 201 13 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 9 31 201 9 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 11 1 201 11 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 12 4 201 12 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 13 4 201 13 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 29 8 201 29 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 30 2 201 31 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 30 9 201 31 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 32 1 201 34 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 32 9 201 33 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 33 2 201 35 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 33 8 201 33 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 34 3 201 36 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 -15 35 201 -12 minecraft:sandstone
execute if score #zs room matches 1 run fill 33 202 -15 35 202 -12 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 -14 32 201 -10 minecraft:sandstone
execute if score #zs room matches 1 run fill 32 202 -14 32 202 -10 minecraft:red_sand
execute if score #zs room matches 1 run fill 36 201 -14 36 201 -12 minecraft:sandstone
execute if score #zs room matches 1 run fill 36 202 -14 36 202 -12 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 -13 31 201 -13 minecraft:sandstone
execute if score #zs room matches 1 run fill 27 202 -13 31 202 -13 minecraft:red_sand
execute if score #zs room matches 1 run fill 37 201 -13 37 201 -11 minecraft:sandstone
execute if score #zs room matches 1 run fill 37 202 -13 37 202 -11 minecraft:red_sand
execute if score #zs room matches 1 run fill 29 201 -12 31 201 -12 minecraft:sandstone
execute if score #zs room matches 1 run fill 29 202 -12 31 202 -12 minecraft:red_sand
execute if score #zs room matches 1 run fill 31 201 -11 31 201 -11 minecraft:sandstone
execute if score #zs room matches 1 run fill 31 202 -11 31 202 -11 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 -11 34 201 -11 minecraft:sandstone
execute if score #zs room matches 1 run fill 33 202 -11 34 202 -11 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 -10 27 201 -3 minecraft:sandstone
execute if score #zs room matches 1 run fill 27 202 -10 27 202 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 -10 33 201 -5 minecraft:sandstone
execute if score #zs room matches 1 run fill 33 202 -10 33 202 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 -8 34 201 -6 minecraft:sandstone
execute if score #zs room matches 1 run fill 34 202 -8 34 202 -6 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 -6 32 201 -4 minecraft:sandstone
execute if score #zs room matches 1 run fill 32 202 -6 32 202 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill 31 201 -5 31 201 -3 minecraft:sandstone
execute if score #zs room matches 1 run fill 31 202 -5 31 202 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 -4 26 201 -4 minecraft:sandstone
execute if score #zs room matches 1 run fill 26 202 -4 26 202 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 -4 30 201 -3 minecraft:sandstone
execute if score #zs room matches 1 run fill 28 202 -4 30 202 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 3 6 201 4 minecraft:sandstone
execute if score #zs room matches 1 run fill 2 202 3 6 202 4 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 4 1 201 10 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 202 4 1 202 10 minecraft:red_sand
execute if score #zs room matches 1 run fill 7 201 4 7 201 4 minecraft:sandstone
execute if score #zs room matches 1 run fill 7 202 4 7 202 4 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 5 5 201 5 minecraft:sandstone
execute if score #zs room matches 1 run fill 5 202 5 5 202 5 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 8 4 201 11 minecraft:sandstone
execute if score #zs room matches 1 run fill 4 202 8 4 202 11 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 10 3 201 11 minecraft:sandstone
execute if score #zs room matches 1 run fill 2 202 10 3 202 11 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 30 7 201 32 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 202 30 7 202 32 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 32 2 201 32 minecraft:sandstone
execute if score #zs room matches 1 run fill 2 202 32 2 202 32 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 32 8 201 32 minecraft:sandstone
execute if score #zs room matches 1 run fill 8 202 32 8 202 32 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 33 3 201 33 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 202 33 3 202 33 minecraft:red_sand
execute if score #zs room matches 1 run fill 29 201 -11 30 202 -5 minecraft:sandstone
execute if score #zs room matches 1 run fill 29 203 -11 30 203 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 -10 28 202 -5 minecraft:sandstone
execute if score #zs room matches 1 run fill 28 203 -10 28 203 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 31 201 -10 31 202 -6 minecraft:sandstone
execute if score #zs room matches 1 run fill 31 203 -10 31 203 -6 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 -9 32 202 -7 minecraft:sandstone
execute if score #zs room matches 1 run fill 32 203 -9 32 203 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 5 4 202 5 minecraft:sandstone
execute if score #zs room matches 1 run fill 2 203 5 4 203 5 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 6 2 202 9 minecraft:sandstone
execute if score #zs room matches 1 run fill 2 203 6 2 203 9 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 8 3 202 9 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 203 8 3 203 9 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 1 12 205 1 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 9 206 1 12 206 1 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 2 11 205 3 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 9 206 2 11 206 3 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 2 12 205 3 minecraft:terracotta
execute if score #zs room matches 1 run fill 12 206 2 12 206 3 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 -12 28 207 -11 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 27 208 -12 28 208 -11 minecraft:red_sand
execute if score #zs room matches 1 run fill 36 201 -10 36 207 -10 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 36 208 -10 36 208 -10 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 6 4 207 7 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 3 208 6 4 208 7 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 29 11 207 31 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 11 208 29 11 208 31 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 30 10 207 30 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 10 208 30 10 208 30 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 -11 36 207 -11 minecraft:terracotta
execute if score #zs room matches 1 run fill 35 208 -11 36 208 -11 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 -10 35 207 -9 minecraft:terracotta
execute if score #zs room matches 1 run fill 34 208 -10 35 208 -9 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 30 12 207 30 minecraft:terracotta
execute if score #zs room matches 1 run fill 12 208 30 12 208 30 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 186 2 24 199 7 minecraft:sandstone
execute if score #zs room matches 1 run fill 26 186 2 31 199 7 minecraft:sandstone
execute if score #zs room matches 1 run fill 33 186 2 39 199 7 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 186 11 24 199 15 minecraft:sandstone
execute if score #zs room matches 1 run fill 26 186 11 39 199 15 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 186 3 23 186 6 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 187 3 23 188 6 minecraft:sand
execute if score #zs room matches 1 run fill 20 189 3 23 201 6 minecraft:air
execute if score #zs room matches 1 run fill 27 186 3 30 186 6 minecraft:sandstone
execute if score #zs room matches 1 run fill 27 187 3 30 188 6 minecraft:sand
execute if score #zs room matches 1 run fill 27 189 3 30 201 6 minecraft:air
execute if score #zs room matches 1 run fill 34 186 3 38 186 6 minecraft:sandstone
execute if score #zs room matches 1 run fill 34 187 3 38 188 6 minecraft:sand
execute if score #zs room matches 1 run fill 34 189 3 38 201 6 minecraft:air
execute if score #zs room matches 1 run fill 20 186 12 23 186 14 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 187 12 23 188 14 minecraft:sand
execute if score #zs room matches 1 run fill 20 189 12 23 201 14 minecraft:air
execute if score #zs room matches 1 run fill 27 186 12 38 186 14 minecraft:sandstone
execute if score #zs room matches 1 run fill 27 187 12 38 188 14 minecraft:sand
execute if score #zs room matches 2 run fill 27 189 12 38 201 14 minecraft:air
execute if score #zs room matches 3 positioned 12 201 20 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 4 positioned 8 201 19 run function rlk:room/prop/sd_palm
execute if score #zs room matches 5 positioned 31 204 -7 run function rlk:room/prop/sd_pots
execute if score #zs room matches 6 positioned 7 201 23 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 7 positioned 23 201 -3 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned 5 203 3 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned 9 201 16 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 10 positioned 32 201 0 run function rlk:room/prop/sd_rock
execute if score #zs room matches 10 positioned 25 201 -17 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 10 positioned 25 201 15 run function rlk:room/prop/sd_rock
execute if score #zs room matches 10 positioned 17 201 18 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 10 positioned 13 201 15 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 10 positioned 18 201 7 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 10 positioned 3 201 23 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 10 positioned 30 201 7 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 10 positioned 6 201 26 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 10 positioned 29 201 11 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 10 positioned 36 203 -14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 14 201 13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 38 202 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 8 201 34 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 33 203 -12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 19 201 4 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 30 204 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 3 203 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 34 201 -1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 25 201 14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 4 201 22 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 11 201 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 6 203 31 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 19 201 17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 15 201 30 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 3 201 26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 20 201 17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 37 201 11 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 14 201 8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 24 201 2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 3 202 36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 29 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 7 203 32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 27 201 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 1 203 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 18 201 33 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 29 201 17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 run setblock 9 207 1 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 9 207 2 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 10 207 1 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 10 207 2 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 11 207 1 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 11 207 3 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 28 209 -12 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 35 209 -11 minecraft:dead_bush keep
return 11
