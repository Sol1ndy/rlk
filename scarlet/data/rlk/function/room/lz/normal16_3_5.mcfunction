# 구역 건설 (normal16_3, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -19 38 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 38 209 -1 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 0 39 208 19 minecraft:air
execute if score #zs room matches 1 run fill 21 209 0 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 39 201 20 39 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 39 38 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 20 38 208 38 minecraft:air
execute if score #zs room matches 1 run fill 21 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 40 200 0 59 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 59 201 0 59 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 0 58 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 19 58 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 1 58 208 18 minecraft:air
execute if score #zs room matches 1 run fill 40 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 21 200 -2 25 200 0 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 27 200 15 31 200 16 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 32 200 6 33 200 9 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 40 200 15 44 200 18 minecraft:sandstone
execute if score #zs room matches 1 run fill 22 200 26 23 200 27 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 24 200 4 27 200 6 minecraft:sand
execute if score #zs room matches 1 run fill 30 200 -19 34 200 -18 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 31 200 -3 33 200 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 20 206 -7 20 209 -6 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 20 201 -9 20 202 -6 minecraft:sandstone
execute if score #zs room matches 1 run fill 39 210 -12 39 210 -12 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 39 206 -6 39 209 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill 39 201 -14 39 202 -14 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 39 202 -5 39 205 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 39 201 -18 39 201 -17 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 21 202 -20 25 202 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill 26 201 -20 27 202 -20 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 22 207 -20 27 208 -20 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 22 205 -20 27 205 -20 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 31 207 -20 35 209 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill 34 204 -20 34 204 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 208 16 20 210 17 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 20 204 14 20 204 18 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 208 17 20 208 19 minecraft:terracotta
execute if score #zs room matches 1 run fill 20 205 10 20 205 15 minecraft:terracotta
execute if score #zs room matches 1 run fill 20 205 14 20 208 18 minecraft:terracotta
execute if score #zs room matches 1 run fill 20 208 32 20 210 37 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 201 26 20 202 29 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 20 208 32 20 208 33 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 20 206 26 20 209 29 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 204 29 20 206 32 minecraft:sandstone
execute if score #zs room matches 1 run fill 39 201 22 39 203 26 minecraft:terracotta
execute if score #zs room matches 1 run fill 39 206 22 39 209 22 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 39 206 20 39 206 25 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 39 208 20 39 209 20 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 39 201 24 39 202 25 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 35 208 39 37 210 39 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 22 202 39 25 203 39 minecraft:terracotta
execute if score #zs room matches 1 run fill 26 203 39 30 206 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 28 201 39 32 201 39 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 59 205 13 59 207 18 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 59 201 14 59 202 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 59 205 0 59 207 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 59 201 13 59 202 14 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 59 210 9 59 210 11 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 42 209 0 44 210 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 54 202 0 57 204 0 minecraft:sandstone
execute if score #zs room matches 1 run fill 41 209 0 44 209 0 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 52 209 19 56 210 19 minecraft:sandstone
execute if score #zs room matches 1 run fill 43 209 19 45 210 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 41 203 19 43 206 19 minecraft:sandstone
execute if score #zs room matches 1 run fill 45 205 19 47 207 19 minecraft:sandstone
execute if score #zs room matches 1 run fill 51 205 19 54 205 19 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 -19 38 210 -1 minecraft:air
execute if score #zs room matches 1 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 0 39 210 19 minecraft:air
execute if score #zs room matches 1 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 20 38 210 38 minecraft:air
execute if score #zs room matches 1 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 1 58 210 18 minecraft:air
execute if score #zs room matches 1 run fill 26 201 -12 30 201 -12 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 -11 26 201 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill 31 201 -11 31 201 -11 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 -10 32 201 -6 minecraft:red_sand
execute if score #zs room matches 1 run fill 31 201 -5 31 201 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 -4 28 201 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 -4 30 201 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 4 37 201 4 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 5 34 201 5 minecraft:red_sand
execute if score #zs room matches 1 run fill 37 201 5 37 201 7 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 6 35 201 12 minecraft:red_sand
execute if score #zs room matches 1 run fill 38 201 8 41 201 8 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 9 41 201 10 minecraft:red_sand
execute if score #zs room matches 1 run fill 40 201 11 40 201 11 minecraft:red_sand
execute if score #zs room matches 1 run fill 36 201 12 39 201 12 minecraft:red_sand
execute if score #zs room matches 1 run fill 48 201 13 50 201 14 minecraft:red_sand
execute if score #zs room matches 1 run fill 48 201 15 48 201 18 minecraft:red_sand
execute if score #zs room matches 1 run fill 50 201 15 50 201 18 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 22 27 201 27 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 23 34 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 24 35 201 27 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 25 26 201 33 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 25 28 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill 36 201 25 36 201 33 minecraft:red_sand
execute if score #zs room matches 1 run fill 37 201 26 37 201 32 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 31 35 201 31 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 32 27 201 34 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 -11 30 201 -11 minecraft:sandstone
execute if score #zs room matches 1 run fill 27 202 -11 30 202 -11 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 -10 27 201 -5 minecraft:sandstone
execute if score #zs room matches 1 run fill 27 202 -10 27 202 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 -10 31 201 -10 minecraft:sandstone
execute if score #zs room matches 1 run fill 30 202 -10 31 202 -10 minecraft:red_sand
execute if score #zs room matches 1 run fill 31 201 -9 31 201 -6 minecraft:sandstone
execute if score #zs room matches 1 run fill 31 202 -9 31 202 -6 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 -6 30 201 -6 minecraft:sandstone
execute if score #zs room matches 1 run fill 30 202 -6 30 202 -6 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 5 36 201 5 minecraft:sandstone
execute if score #zs room matches 1 run fill 35 202 5 36 202 5 minecraft:red_sand
execute if score #zs room matches 1 run fill 36 201 6 36 201 11 minecraft:sandstone
execute if score #zs room matches 1 run fill 36 202 6 36 202 11 minecraft:red_sand
execute if score #zs room matches 1 run fill 37 201 8 37 201 8 minecraft:sandstone
execute if score #zs room matches 1 run fill 37 202 8 37 202 8 minecraft:red_sand
execute if score #zs room matches 1 run fill 38 201 9 40 201 9 minecraft:sandstone
execute if score #zs room matches 1 run fill 38 202 9 40 202 9 minecraft:red_sand
execute if score #zs room matches 1 run fill 39 201 10 40 201 10 minecraft:sandstone
execute if score #zs room matches 1 run fill 39 202 10 40 202 10 minecraft:red_sand
execute if score #zs room matches 1 run fill 37 201 11 39 201 11 minecraft:sandstone
execute if score #zs room matches 1 run fill 37 202 11 39 202 11 minecraft:red_sand
execute if score #zs room matches 1 run fill 49 201 15 49 201 18 minecraft:sandstone
execute if score #zs room matches 1 run fill 49 202 15 49 202 18 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 23 28 201 24 minecraft:sandstone
execute if score #zs room matches 1 run fill 28 202 23 28 202 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 26 28 201 30 minecraft:sandstone
execute if score #zs room matches 1 run fill 28 202 26 28 202 30 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 26 34 201 27 minecraft:sandstone
execute if score #zs room matches 1 run fill 34 202 26 34 202 27 minecraft:red_sand
execute if score #zs room matches 1 run fill 29 201 27 33 201 28 minecraft:sandstone
execute if score #zs room matches 1 run fill 29 202 27 33 202 28 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 28 27 201 30 minecraft:sandstone
execute if score #zs room matches 1 run fill 27 202 28 27 202 30 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 28 35 201 28 minecraft:sandstone
execute if score #zs room matches 1 run fill 35 202 28 35 202 28 minecraft:red_sand
execute if score #zs room matches 1 run fill 29 201 29 32 201 30 minecraft:sandstone
execute if score #zs room matches 1 run fill 29 202 29 32 202 30 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 30 33 201 30 minecraft:sandstone
execute if score #zs room matches 1 run fill 33 202 30 33 202 30 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 30 35 201 30 minecraft:sandstone
execute if score #zs room matches 1 run fill 35 202 30 35 202 30 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 22 28 201 22 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 28 202 22 28 202 22 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 -10 29 202 -7 minecraft:sandstone
execute if score #zs room matches 1 run fill 28 203 -10 29 203 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 -9 30 202 -7 minecraft:sandstone
execute if score #zs room matches 1 run fill 30 203 -9 30 203 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 -6 28 202 -6 minecraft:sandstone
execute if score #zs room matches 1 run fill 28 203 -6 28 203 -6 minecraft:red_sand
execute if score #zs room matches 1 run fill 37 201 9 37 202 10 minecraft:sandstone
execute if score #zs room matches 1 run fill 37 203 9 37 203 10 minecraft:red_sand
execute if score #zs room matches 1 run fill 38 201 10 38 202 10 minecraft:sandstone
execute if score #zs room matches 1 run fill 38 203 10 38 203 10 minecraft:red_sand
execute if score #zs room matches 1 run fill 29 201 22 33 202 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 29 203 22 33 203 23 minecraft:red_sand
execute if score #zs room matches 1 run fill 29 201 24 29 202 26 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 29 203 24 29 203 26 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 24 33 202 26 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 33 203 24 33 203 26 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 24 32 202 26 minecraft:terracotta
execute if score #zs room matches 1 run fill 30 203 24 32 203 26 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 16 22 206 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 21 207 16 22 207 20 minecraft:red_sand
execute if score #zs room matches 1 run fill 29 201 -6 29 207 -4 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 29 208 -6 29 208 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 -5 28 207 -5 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 28 208 -5 28 208 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 -5 30 207 -5 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 30 208 -5 30 208 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 28 34 207 30 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 34 208 28 34 208 30 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 29 33 207 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 33 208 29 33 208 29 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 29 35 207 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 35 208 29 35 208 29 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 186 -1 27 199 5 minecraft:sandstone
execute if score #zs room matches 1 run fill 39 186 0 46 199 6 minecraft:sandstone
execute if score #zs room matches 1 run fill 52 186 0 56 199 6 minecraft:sandstone
execute if score #zs room matches 1 run fill 52 186 8 56 199 19 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 186 0 26 186 4 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 187 0 26 188 4 minecraft:sand
execute if score #zs room matches 1 run fill 21 189 0 26 201 4 minecraft:air
execute if score #zs room matches 1 run fill 40 186 1 45 186 5 minecraft:sandstone
execute if score #zs room matches 1 run fill 40 187 1 45 188 5 minecraft:sand
execute if score #zs room matches 1 run fill 40 189 1 45 201 5 minecraft:air
execute if score #zs room matches 1 run fill 53 186 1 55 186 5 minecraft:sandstone
execute if score #zs room matches 1 run fill 53 187 1 55 188 5 minecraft:sand
execute if score #zs room matches 1 run fill 53 189 1 55 201 5 minecraft:air
execute if score #zs room matches 1 run fill 53 186 9 55 186 18 minecraft:sandstone
execute if score #zs room matches 1 run fill 53 187 9 55 188 18 minecraft:sand
execute if score #zs room matches 2 run fill 53 189 9 55 201 18 minecraft:air
execute if score #zs room matches 3 positioned 51 201 8 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 4 positioned 30 201 -14 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned 38 201 15 run function rlk:room/prop/sd_rock
execute if score #zs room matches 6 positioned 42 201 10 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 7 positioned 51 201 12 run function rlk:room/prop/sd_rock
execute if score #zs room matches 8 positioned 34 201 -1 run function rlk:room/prop/sd_pots
execute if score #zs room matches 9 positioned 35 201 16 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 10 positioned 29 201 18 run function rlk:room/prop/sd_palm
execute if score #zs room matches 10 positioned 38 201 -14 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 10 positioned 29 201 15 run function rlk:room/prop/sd_palm
execute if score #zs room matches 10 positioned 35 201 -16 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 10 positioned 46 201 13 run function rlk:room/prop/sd_rock
execute if score #zs room matches 10 positioned 23 201 12 run function rlk:room/prop/sd_rock
execute if score #zs room matches 10 positioned 27 201 -19 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 10 positioned 38 201 -15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 35 202 12 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 25 201 6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 34 201 -14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 58 201 11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 57 201 7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 23 201 25 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 52 201 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 49 201 3 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 53 201 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 32 201 3 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 22 201 -6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 39 201 16 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 36 202 33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 41 202 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 31 203 -8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 36 202 4 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 35 201 36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 47 201 13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 28 201 35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 23 201 21 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 45 201 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 33 201 0 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 48 201 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 37 201 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 run setblock 21 208 16 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 21 208 17 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 22 208 18 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 28 209 -5 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 29 209 -6 minecraft:dead_bush keep
return 11
