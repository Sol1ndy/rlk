# 구역 건설 (normal7_3, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -1 19 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -20 19 208 -2 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -20 19 209 -2 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 20 201 -20 38 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 20 201 -1 38 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 20 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 1 run fill 20 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 27 200 -13 30 200 -12 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 30 200 -15 33 200 -13 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 11 200 -6 12 200 -5 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 8 200 -29 11 200 -27 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 201 -23 0 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 210 -32 0 210 -29 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 0 204 -25 0 206 -21 minecraft:terracotta
execute if score #zs room matches 1 run fill 0 210 -28 0 210 -24 minecraft:terracotta
execute if score #zs room matches 1 run fill 0 202 -33 0 204 -33 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 19 202 -33 19 203 -29 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 19 201 -39 19 204 -37 minecraft:terracotta
execute if score #zs room matches 1 run fill 19 206 -30 19 209 -26 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 19 206 -27 19 209 -22 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 19 201 -27 19 202 -22 minecraft:terracotta
execute if score #zs room matches 1 run fill 19 210 -37 19 210 -37 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 7 201 -40 11 204 -40 minecraft:sandstone
execute if score #zs room matches 1 run fill 2 201 -40 3 202 -40 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 2 202 -40 7 204 -40 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 9 205 -40 11 208 -40 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 10 201 -40 13 202 -40 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 0 201 -10 0 202 -6 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 208 -12 0 210 -7 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 202 -15 0 202 -10 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 0 207 -13 0 210 -8 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 11 205 -1 14 207 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 10 201 -1 13 202 -1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 16 204 -1 17 204 -1 minecraft:terracotta
execute if score #zs room matches 1 run fill 13 201 -1 16 201 -1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 39 206 -16 39 208 -12 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 39 205 -20 39 205 -15 minecraft:terracotta
execute if score #zs room matches 1 run fill 39 201 -19 39 202 -14 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 39 204 -13 39 207 -9 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 39 209 -13 39 210 -11 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 21 207 -20 23 207 -20 minecraft:terracotta
execute if score #zs room matches 1 run fill 20 204 -20 20 204 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill 31 201 -20 34 202 -20 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 34 206 -20 38 209 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 32 205 -20 34 206 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 32 202 -20 35 203 -20 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 27 209 -1 32 209 -1 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 33 201 -1 38 202 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 34 210 -1 34 210 -1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 22 207 -1 25 210 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill 37 201 -1 37 203 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill 24 206 -1 29 209 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 1 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 -1 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 -20 19 210 -2 minecraft:air
execute if score #zs room matches 1 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 20 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 20 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 20 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 1 run fill 16 201 -34 18 201 -30 minecraft:red_sand
execute if score #zs room matches 1 run fill 15 201 -33 15 201 -30 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 -20 7 201 -18 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 -19 2 201 -11 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 -19 8 201 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 -18 9 201 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 -17 4 201 -10 minecraft:red_sand
execute if score #zs room matches 1 run fill 7 201 -17 7 201 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 -17 10 201 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 -15 6 201 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill 13 201 -15 17 201 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 -14 5 201 -10 minecraft:red_sand
execute if score #zs room matches 1 run fill 15 201 -14 19 201 -14 minecraft:red_sand
execute if score #zs room matches 1 run fill 15 201 -13 15 201 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill 17 201 -13 19 201 -13 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 -12 1 201 -12 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 201 -12 19 201 -10 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -9 21 201 -6 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 201 -7 19 201 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 22 201 -7 24 201 -6 minecraft:red_sand
execute if score #zs room matches 1 run fill 16 201 -6 16 201 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill 25 201 -6 26 201 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 17 201 -5 18 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 -4 27 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 16 201 -13 16 201 -7 minecraft:sandstone
execute if score #zs room matches 1 run fill 16 202 -13 16 202 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill 17 201 -12 18 201 -6 minecraft:sandstone
execute if score #zs room matches 1 run fill 17 202 -12 18 202 -6 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 201 -9 19 201 -8 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 202 -9 19 202 -8 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -5 24 201 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 202 -5 24 202 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 201 -4 19 201 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 202 -4 19 202 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 25 201 -4 25 201 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill 25 202 -4 25 202 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 -18 1 206 -15 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 1 207 -18 1 207 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 -17 6 206 -16 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 5 207 -17 6 207 -16 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 -14 1 206 -13 minecraft:terracotta
execute if score #zs room matches 1 run fill 1 207 -14 1 207 -13 minecraft:red_sand
execute if score #zs room matches 1 run fill 31 201 -3 36 206 -2 minecraft:terracotta
execute if score #zs room matches 1 run fill 31 207 -3 36 207 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 186 -28 19 199 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill 11 186 -27 18 186 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill 11 187 -27 18 188 -21 minecraft:sand
execute if score #zs room matches 2 run fill 11 189 -27 18 201 -21 minecraft:air
execute if score #zs room matches 3 positioned 24 203 -5 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 4 positioned 24 201 -15 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 7 201 -26 run function rlk:room/prop/sd_rock
execute if score #zs room matches 6 positioned 10 201 -34 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 7 positioned 17 202 -33 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned 23 201 -12 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 7 positioned 32 201 -9 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 7 positioned 32 201 -16 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 7 positioned 9 202 -15 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned 1 201 -35 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned 28 201 -19 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned 6 201 -36 run function rlk:room/prop/sd_palm
execute if score #zs room matches 7 positioned 29 201 -15 run function rlk:room/prop/sd_palm
execute if score #zs room matches 7 positioned 13 201 -37 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned 5 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 3 201 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 9 201 -38 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 28 201 -3 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 3 201 -31 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 10 201 -12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 18 201 -22 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 12 201 -26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 16 201 -21 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 1 201 -34 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 13 201 -33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 1 201 -7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 38 201 -7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 3 201 -32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 38 201 -11 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 13 201 -7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 12 201 -22 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 38 201 -7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 17 202 -5 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 run setblock 1 208 -17 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 1 208 -16 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 1 208 -15 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 1 208 -13 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 5 208 -16 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 6 208 -17 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 31 208 -3 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 31 208 -2 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 35 208 -3 minecraft:dead_bush keep
return 8
