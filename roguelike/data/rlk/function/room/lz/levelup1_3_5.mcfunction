# 구역 건설 (levelup1_3, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 39 201 -40 39 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -40 38 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -39 38 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -39 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -20 39 200 -1 minecraft:red_sand
execute if score #zs room matches 2 run fill 20 201 -20 20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 -1 39 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 -20 39 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -20 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 -20 59 200 -1 minecraft:red_sand
execute if score #zs room matches 2 run fill 59 201 -20 59 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 40 201 -20 58 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 40 201 -1 58 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 40 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 40 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 30 200 -7 31 200 -6 minecraft:sandstone
execute if score #zs room matches 2 run fill 34 200 -10 36 200 -9 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 50 200 -10 53 200 -9 minecraft:sand
execute if score #zs room matches 2 run fill 54 200 -16 58 200 -15 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 29 200 -10 31 200 -8 minecraft:sand
execute if score #zs room matches 2 run fill 37 200 -19 40 200 -18 minecraft:sandstone
execute if score #zs room matches 2 run fill 42 200 -9 45 200 -8 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 20 201 -35 20 202 -30 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 20 206 -28 20 206 -28 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 20 208 -34 20 210 -30 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 39 204 -30 39 204 -28 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 39 203 -27 39 206 -26 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 39 207 -36 39 210 -33 minecraft:sandstone
execute if score #zs room matches 2 run fill 39 203 -31 39 204 -28 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 25 205 -40 30 207 -40 minecraft:sandstone
execute if score #zs room matches 2 run fill 29 201 -40 30 202 -40 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 28 201 -40 33 202 -40 minecraft:sandstone
execute if score #zs room matches 2 run fill 26 202 -40 30 205 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 21 209 -40 24 210 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 25 203 -40 29 205 -40 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 20 202 -12 20 205 -10 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 20 202 -13 20 205 -8 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 20 202 -12 20 204 -12 minecraft:sandstone
execute if score #zs room matches 2 run fill 20 206 -9 20 207 -7 minecraft:terracotta
execute if score #zs room matches 2 run fill 20 205 -11 20 208 -10 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 27 209 -1 30 210 -1 minecraft:terracotta
execute if score #zs room matches 2 run fill 30 205 -1 33 208 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 27 201 -1 32 202 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 21 205 -1 25 208 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 59 205 -8 59 208 -7 minecraft:terracotta
execute if score #zs room matches 2 run fill 59 209 -16 59 209 -15 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 59 209 -8 59 209 -4 minecraft:sandstone
execute if score #zs room matches 2 run fill 59 210 -6 59 210 -3 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 59 204 -12 59 207 -12 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 59 202 -16 59 205 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill 49 204 -20 50 206 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 47 201 -20 50 201 -20 minecraft:terracotta
execute if score #zs room matches 2 run fill 51 201 -20 55 201 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 51 205 -1 54 205 -1 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 52 206 -1 57 208 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 54 205 -1 59 208 -1 minecraft:terracotta
execute if score #zs room matches 2 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -39 38 210 -21 minecraft:air
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 39 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 40 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 26 201 -39 26 201 -39 minecraft:red_sand
execute if score #zs room matches 2 run fill 35 201 -39 36 201 -39 minecraft:red_sand
execute if score #zs room matches 2 run fill 27 201 -38 27 201 -37 minecraft:red_sand
execute if score #zs room matches 2 run fill 36 201 -38 36 201 -33 minecraft:red_sand
execute if score #zs room matches 2 run fill 28 201 -36 28 201 -30 minecraft:red_sand
execute if score #zs room matches 2 run fill 35 201 -33 35 201 -32 minecraft:red_sand
execute if score #zs room matches 2 run fill 34 201 -32 34 201 -31 minecraft:red_sand
execute if score #zs room matches 2 run fill 33 201 -31 33 201 -31 minecraft:red_sand
execute if score #zs room matches 2 run fill 29 201 -30 32 201 -30 minecraft:red_sand
execute if score #zs room matches 2 run fill 37 201 -9 37 201 -8 minecraft:red_sand
execute if score #zs room matches 2 run fill 35 201 -8 36 201 -8 minecraft:red_sand
execute if score #zs room matches 2 run fill 38 201 -8 40 201 -8 minecraft:red_sand
execute if score #zs room matches 2 run fill 35 201 -7 35 201 -7 minecraft:red_sand
execute if score #zs room matches 2 run fill 39 201 -7 41 201 -7 minecraft:red_sand
execute if score #zs room matches 2 run fill 36 201 -6 36 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 40 201 -6 41 201 -6 minecraft:red_sand
execute if score #zs room matches 2 run fill 41 201 -5 41 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 50 201 -4 58 201 -4 minecraft:red_sand
execute if score #zs room matches 2 run fill 50 201 -3 50 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 40 201 -2 40 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 27 201 -39 28 201 -39 minecraft:sandstone
execute if score #zs room matches 2 run fill 27 202 -39 28 202 -39 minecraft:red_sand
execute if score #zs room matches 2 run fill 32 201 -39 34 201 -39 minecraft:sandstone
execute if score #zs room matches 2 run fill 32 202 -39 34 202 -39 minecraft:red_sand
execute if score #zs room matches 2 run fill 28 201 -38 28 201 -37 minecraft:sandstone
execute if score #zs room matches 2 run fill 28 202 -38 28 202 -37 minecraft:red_sand
execute if score #zs room matches 2 run fill 33 201 -38 35 201 -38 minecraft:sandstone
execute if score #zs room matches 2 run fill 33 202 -38 35 202 -38 minecraft:red_sand
execute if score #zs room matches 2 run fill 34 201 -37 35 201 -34 minecraft:sandstone
execute if score #zs room matches 2 run fill 34 202 -37 35 202 -34 minecraft:red_sand
execute if score #zs room matches 2 run fill 29 201 -36 29 201 -31 minecraft:sandstone
execute if score #zs room matches 2 run fill 29 202 -36 29 202 -31 minecraft:red_sand
execute if score #zs room matches 2 run fill 33 201 -34 33 201 -32 minecraft:sandstone
execute if score #zs room matches 2 run fill 33 202 -34 33 202 -32 minecraft:red_sand
execute if score #zs room matches 2 run fill 32 201 -33 32 201 -31 minecraft:sandstone
execute if score #zs room matches 2 run fill 32 202 -33 32 202 -31 minecraft:red_sand
execute if score #zs room matches 2 run fill 34 201 -33 34 201 -33 minecraft:sandstone
execute if score #zs room matches 2 run fill 34 202 -33 34 202 -33 minecraft:red_sand
execute if score #zs room matches 2 run fill 30 201 -32 31 201 -31 minecraft:sandstone
execute if score #zs room matches 2 run fill 30 202 -32 31 202 -31 minecraft:red_sand
execute if score #zs room matches 2 run fill 36 201 -7 38 201 -7 minecraft:sandstone
execute if score #zs room matches 2 run fill 36 202 -7 38 202 -7 minecraft:red_sand
execute if score #zs room matches 2 run fill 37 201 -6 39 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 37 202 -6 39 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 40 201 -5 40 201 -3 minecraft:sandstone
execute if score #zs room matches 2 run fill 40 202 -5 40 202 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill 51 201 -3 58 201 -3 minecraft:sandstone
execute if score #zs room matches 2 run fill 51 202 -3 58 202 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill 51 201 -2 52 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 51 202 -2 52 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 58 201 -2 58 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 58 202 -2 58 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 29 201 -39 31 202 -37 minecraft:sandstone
execute if score #zs room matches 2 run fill 29 203 -39 31 203 -37 minecraft:red_sand
execute if score #zs room matches 2 run fill 32 201 -38 32 202 -34 minecraft:sandstone
execute if score #zs room matches 2 run fill 32 203 -38 32 203 -34 minecraft:red_sand
execute if score #zs room matches 2 run fill 33 201 -37 33 202 -35 minecraft:sandstone
execute if score #zs room matches 2 run fill 33 203 -37 33 203 -35 minecraft:red_sand
execute if score #zs room matches 2 run fill 30 201 -36 31 202 -33 minecraft:sandstone
execute if score #zs room matches 2 run fill 30 203 -36 31 203 -33 minecraft:red_sand
execute if score #zs room matches 2 run fill 53 201 -2 57 202 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 53 203 -2 57 203 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 38 201 -39 38 206 -37 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 38 207 -39 38 207 -37 minecraft:red_sand
execute if score #zs room matches 2 run fill 34 201 -18 35 206 -17 minecraft:terracotta
execute if score #zs room matches 2 run fill 34 207 -18 35 207 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill 21 201 -14 23 207 -13 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 21 208 -14 23 208 -13 minecraft:red_sand
execute if score #zs room matches 2 run fill 33 201 -30 34 207 -29 minecraft:terracotta
execute if score #zs room matches 2 run fill 33 208 -30 34 208 -29 minecraft:red_sand
execute if score #zs room matches 2 run fill 21 201 -15 23 207 -15 minecraft:terracotta
execute if score #zs room matches 2 run fill 21 208 -15 23 208 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill 21 201 -12 23 207 -10 minecraft:terracotta
execute if score #zs room matches 2 run fill 21 208 -12 23 208 -10 minecraft:red_sand
execute if score #zs room matches 2 run fill 43 186 -20 47 199 -8 minecraft:sandstone
execute if score #zs room matches 2 run fill 39 186 -18 44 199 -12 minecraft:sandstone
execute if score #zs room matches 2 run fill 46 186 -18 48 199 -12 minecraft:sandstone
execute if score #zs room matches 2 run fill 50 186 -18 59 199 -12 minecraft:sandstone
execute if score #zs room matches 2 run fill 50 186 -13 57 199 -6 minecraft:sandstone
execute if score #zs room matches 2 run fill 43 186 -6 47 199 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill 44 186 -19 46 186 -9 minecraft:sandstone
execute if score #zs room matches 2 run fill 44 187 -19 46 188 -9 minecraft:sand
execute if score #zs room matches 2 run fill 44 189 -19 46 201 -9 minecraft:air
execute if score #zs room matches 2 run fill 40 186 -17 43 186 -13 minecraft:sandstone
execute if score #zs room matches 2 run fill 40 187 -17 43 188 -13 minecraft:sand
execute if score #zs room matches 2 run fill 40 189 -17 43 201 -13 minecraft:air
execute if score #zs room matches 2 run fill 47 186 -17 47 186 -13 minecraft:sandstone
execute if score #zs room matches 2 run fill 47 187 -17 47 188 -13 minecraft:sand
execute if score #zs room matches 2 run fill 47 189 -17 47 201 -13 minecraft:air
execute if score #zs room matches 2 run fill 51 186 -17 58 186 -13 minecraft:sandstone
execute if score #zs room matches 2 run fill 51 187 -17 58 188 -13 minecraft:sand
execute if score #zs room matches 2 run fill 51 189 -17 58 201 -13 minecraft:air
execute if score #zs room matches 2 run fill 51 186 -12 56 186 -7 minecraft:sandstone
execute if score #zs room matches 2 run fill 51 187 -12 56 188 -7 minecraft:sand
execute if score #zs room matches 2 run fill 51 189 -12 56 201 -7 minecraft:air
execute if score #zs room matches 2 run fill 44 186 -5 46 186 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 44 187 -5 46 188 -2 minecraft:sand
execute if score #zs room matches 3 run fill 44 189 -5 46 201 -2 minecraft:air
execute if score #zs room matches 4 positioned 28 201 -16 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 29 201 -28 run function rlk:room/prop/sd_rock
execute if score #zs room matches 6 positioned 34 203 -37 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned 33 201 -25 run function rlk:room/prop/sd_palm
execute if score #zs room matches 8 positioned 21 201 -7 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 9 positioned 25 201 -17 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 10 positioned 38 201 -10 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 10 positioned 47 201 -6 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 10 positioned 25 201 -20 run function rlk:room/prop/sd_palm
execute if score #zs room matches 10 positioned 43 201 -8 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 10 positioned 42 201 -4 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 10 positioned 21 201 -18 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 10 positioned 35 201 -12 run function rlk:room/prop/sd_palm
execute if score #zs room matches 10 positioned 37 201 -30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 56 201 -16 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 22 201 -20 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 36 201 -20 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 49 201 -13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 37 201 -25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 22 201 -7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 22 201 -38 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 37 201 -14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 47 201 -5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 22 201 -31 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 37 201 -10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 26 201 -5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 32 202 -30 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 39 202 -8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 47 201 -13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 44 201 -8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 47 201 -8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 run setblock 21 209 -13 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 22 209 -15 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 22 209 -13 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 22 209 -11 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 23 209 -15 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 23 209 -11 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 23 209 -10 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 34 209 -30 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 34 208 -18 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 34 208 -17 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 35 208 -17 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 38 208 -38 minecraft:dead_bush keep
execute if score #zs room matches 11 positioned 32 204 -35 run function rlk:room/prop/sd_obelisk
return 11
