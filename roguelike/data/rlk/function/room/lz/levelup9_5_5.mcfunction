# 구역 건설 (levelup9_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -1 39 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -2 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 -40 59 200 -21 minecraft:red_sand
execute if score #zs room matches 2 run fill 40 201 -40 40 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 59 201 -40 59 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 41 201 -40 58 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 41 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 41 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:red_sand
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 40 201 -1 58 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 40 201 -20 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -20 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 28 200 -9 30 200 -7 minecraft:sandstone
execute if score #zs room matches 4 run fill 38 200 -12 39 200 -10 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 54 200 -16 56 200 -14 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 32 200 -8 35 200 -5 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 20 202 -7 20 205 -2 minecraft:sandstone
execute if score #zs room matches 4 run fill 20 205 -10 20 208 -5 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill 20 206 -17 20 206 -12 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 20 204 -20 21 204 -20 minecraft:sandstone
execute if score #zs room matches 4 run fill 23 207 -20 24 208 -20 minecraft:terracotta
execute if score #zs room matches 4 run fill 35 207 -20 39 210 -20 minecraft:terracotta
execute if score #zs room matches 4 run fill 24 204 -20 28 205 -20 minecraft:sandstone
execute if score #zs room matches 4 run fill 27 205 -20 31 205 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 27 205 -1 30 207 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill 32 210 -1 37 210 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 27 204 -1 30 207 -1 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 40 201 -39 40 202 -36 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 59 201 -35 59 201 -33 minecraft:sandstone
execute if score #zs room matches 4 run fill 59 206 -35 59 208 -31 minecraft:sandstone
execute if score #zs room matches 4 run fill 40 205 -40 45 205 -40 minecraft:sandstone
execute if score #zs room matches 4 run fill 55 201 -40 57 202 -40 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 47 201 -40 52 202 -40 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 59 202 -13 59 204 -10 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 59 201 -7 59 204 -3 minecraft:sandstone
execute if score #zs room matches 5 run fill 59 206 -9 59 208 -6 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 53 202 -1 57 205 -1 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 54 205 -1 57 206 -1 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 41 208 -1 45 208 -1 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 56 201 -1 59 202 -1 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 39 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 51 201 -39 52 201 -38 minecraft:red_sand
execute if score #zs room matches 5 run fill 46 201 -38 48 201 -38 minecraft:red_sand
execute if score #zs room matches 5 run fill 50 201 -38 50 201 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill 51 201 -37 51 201 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill 52 201 -36 52 201 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill 53 201 -34 53 201 -32 minecraft:red_sand
execute if score #zs room matches 5 run fill 54 201 -33 55 201 -32 minecraft:red_sand
execute if score #zs room matches 5 run fill 57 201 -33 58 201 -32 minecraft:red_sand
execute if score #zs room matches 5 run fill 56 201 -32 56 201 -31 minecraft:red_sand
execute if score #zs room matches 5 run fill 55 201 -31 55 201 -31 minecraft:red_sand
execute if score #zs room matches 5 run fill 57 201 -31 57 201 -31 minecraft:red_sand
execute if score #zs room matches 5 run fill 23 201 -19 23 201 -14 minecraft:red_sand
execute if score #zs room matches 5 run fill 21 201 -15 22 201 -14 minecraft:red_sand
execute if score #zs room matches 5 run fill 24 201 -14 25 201 -14 minecraft:red_sand
execute if score #zs room matches 5 run fill 58 201 -8 58 201 -7 minecraft:red_sand
execute if score #zs room matches 5 run fill 55 201 -6 57 201 -6 minecraft:red_sand
execute if score #zs room matches 5 run fill 52 201 -5 54 201 -5 minecraft:red_sand
execute if score #zs room matches 5 run fill 52 201 -4 53 201 -4 minecraft:red_sand
execute if score #zs room matches 5 run fill 53 201 -3 54 201 -2 minecraft:red_sand
execute if score #zs room matches 5 run fill 58 201 -3 58 201 -2 minecraft:red_sand
execute if score #zs room matches 5 run fill 55 201 -2 57 201 -2 minecraft:red_sand
execute if score #zs room matches 5 run fill 53 201 -39 58 201 -35 minecraft:sandstone
execute if score #zs room matches 5 run fill 53 202 -39 58 202 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill 47 201 -37 47 201 -37 minecraft:sandstone
execute if score #zs room matches 5 run fill 47 202 -37 47 202 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill 52 201 -37 52 201 -37 minecraft:sandstone
execute if score #zs room matches 5 run fill 52 202 -37 52 202 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill 54 201 -34 58 201 -34 minecraft:sandstone
execute if score #zs room matches 5 run fill 54 202 -34 58 202 -34 minecraft:red_sand
execute if score #zs room matches 5 run fill 56 201 -33 56 201 -33 minecraft:sandstone
execute if score #zs room matches 5 run fill 56 202 -33 56 202 -33 minecraft:red_sand
execute if score #zs room matches 5 run fill 21 201 -19 22 201 -16 minecraft:sandstone
execute if score #zs room matches 5 run fill 21 202 -19 22 202 -16 minecraft:red_sand
execute if score #zs room matches 5 run fill 58 201 -6 58 201 -4 minecraft:sandstone
execute if score #zs room matches 5 run fill 58 202 -6 58 202 -4 minecraft:red_sand
execute if score #zs room matches 5 run fill 55 201 -5 57 201 -3 minecraft:sandstone
execute if score #zs room matches 5 run fill 55 202 -5 57 202 -3 minecraft:red_sand
execute if score #zs room matches 5 run fill 54 201 -4 54 201 -4 minecraft:sandstone
execute if score #zs room matches 5 run fill 54 202 -4 54 202 -4 minecraft:red_sand
execute if score #zs room matches 5 run fill 48 201 -37 48 201 -37 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 48 202 -37 48 202 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill 46 201 -37 46 201 -37 minecraft:terracotta
execute if score #zs room matches 5 run fill 46 202 -37 46 202 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill 47 201 -36 47 202 -36 minecraft:sandstone
execute if score #zs room matches 5 run fill 47 203 -36 47 203 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill 48 201 -36 48 202 -36 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 48 203 -36 48 203 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill 46 201 -36 46 202 -36 minecraft:terracotta
execute if score #zs room matches 5 run fill 46 203 -36 46 203 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill 48 201 -35 50 203 -35 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 48 204 -35 50 204 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill 46 201 -34 47 203 -33 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 46 204 -34 47 204 -33 minecraft:red_sand
execute if score #zs room matches 5 run fill 48 201 -32 52 203 -29 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 48 204 -32 52 204 -29 minecraft:red_sand
execute if score #zs room matches 5 run fill 46 201 -35 47 203 -35 minecraft:terracotta
execute if score #zs room matches 5 run fill 46 204 -35 47 204 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill 51 201 -35 52 203 -33 minecraft:terracotta
execute if score #zs room matches 5 run fill 51 204 -35 52 204 -33 minecraft:red_sand
execute if score #zs room matches 5 run fill 48 201 -34 50 203 -33 minecraft:terracotta
execute if score #zs room matches 5 run fill 48 204 -34 50 204 -33 minecraft:red_sand
execute if score #zs room matches 5 run fill 46 201 -32 47 203 -29 minecraft:terracotta
execute if score #zs room matches 5 run fill 46 204 -32 47 204 -29 minecraft:red_sand
execute if score #zs room matches 5 run fill 43 201 -18 43 206 -16 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 43 207 -18 43 207 -16 minecraft:red_sand
execute if score #zs room matches 5 run fill 42 201 -17 42 206 -17 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 42 207 -17 42 207 -17 minecraft:red_sand
execute if score #zs room matches 5 run fill 44 201 -17 44 206 -17 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 44 207 -17 44 207 -17 minecraft:red_sand
execute if score #zs room matches 5 positioned 29 201 -7 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 38 201 -14 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 5 positioned 53 203 -35 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned 33 201 -5 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned 31 201 -14 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 5 positioned 44 201 -26 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 28 201 -13 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned 40 201 -2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 54 203 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 46 201 -2 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 52 201 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 52 201 -7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 42 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 49 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 54 201 -30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 47 205 -33 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 50 201 -11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 24 201 -8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 56 201 -9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 52 201 -3 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 44 201 -14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 22 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 run setblock 43 208 -18 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 43 208 -16 minecraft:dead_bush keep
return 6
