# 구역 건설 (levelup11_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 21 19 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 40 19 200 59 minecraft:red_sand
execute if score #zs room matches 2 run fill 0 201 40 0 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 19 201 40 19 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 59 18 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 40 18 208 58 minecraft:air
execute if score #zs room matches 2 run fill 1 209 40 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 0 39 200 19 minecraft:red_sand
execute if score #zs room matches 3 run fill 20 201 0 20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 39 201 0 39 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 21 201 0 38 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 21 201 1 38 208 19 minecraft:air
execute if score #zs room matches 3 run fill 21 209 1 38 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 20 39 200 39 minecraft:red_sand
execute if score #zs room matches 3 run fill 39 201 20 39 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 20 201 39 38 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 20 201 20 38 208 38 minecraft:air
execute if score #zs room matches 3 run fill 20 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 22 200 24 23 200 27 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 25 200 16 26 200 19 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 31 200 16 34 200 18 minecraft:sand
execute if score #zs room matches 3 run fill 16 200 41 17 200 43 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 20 200 28 21 200 31 minecraft:sand
execute if score #zs room matches 3 run fill 6 200 49 10 200 50 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 35 200 19 36 200 21 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 3 200 22 6 200 23 minecraft:sand
execute if score #zs room matches 3 run fill 31 200 13 34 200 14 minecraft:sand
execute if score #zs room matches 3 run fill 0 202 31 0 203 35 minecraft:sandstone
execute if score #zs room matches 3 run fill 0 205 20 0 205 23 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 0 203 28 0 204 33 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 0 209 35 0 210 38 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 1 201 20 3 201 20 minecraft:sandstone
execute if score #zs room matches 3 run fill 10 207 20 10 208 20 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 0 203 20 4 203 20 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 8 205 20 8 206 20 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 6 207 20 8 207 20 minecraft:sandstone
execute if score #zs room matches 3 run fill 0 202 47 0 203 52 minecraft:chiseled_sandstone
execute if score #zs room matches 3 run fill 0 210 53 0 210 57 minecraft:sandstone
execute if score #zs room matches 3 run fill 0 202 59 0 202 59 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 19 203 54 19 203 55 minecraft:sandstone
execute if score #zs room matches 3 run fill 19 206 47 19 208 47 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 19 201 48 19 202 53 minecraft:sandstone
execute if score #zs room matches 3 run fill 19 208 54 19 208 56 minecraft:sandstone
execute if score #zs room matches 3 run fill 6 201 59 9 201 59 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 16 210 59 19 210 59 minecraft:sandstone
execute if score #zs room matches 3 run fill 2 201 59 6 202 59 minecraft:sandstone
execute if score #zs room matches 3 run fill 18 207 59 18 209 59 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 18 202 59 19 202 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 20 201 7 20 203 11 minecraft:sandstone
execute if score #zs room matches 3 run fill 20 201 15 20 203 18 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 20 201 16 20 202 17 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 39 208 6 39 209 11 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 39 202 1 39 205 6 minecraft:sandstone
execute if score #zs room matches 3 run fill 39 203 13 39 204 18 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 21 209 0 25 210 0 minecraft:sandstone
execute if score #zs room matches 3 run fill 33 205 0 35 207 0 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 39 204 25 39 204 28 minecraft:chiseled_sandstone
execute if score #zs room matches 3 run fill 39 207 23 39 209 24 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 39 203 30 39 204 32 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 39 202 25 39 202 29 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 31 201 39 32 204 39 minecraft:terracotta
execute if score #zs room matches 3 run fill 33 204 39 35 205 39 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 21 19 210 39 minecraft:air
execute if score #zs room matches 3 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 40 18 210 58 minecraft:air
execute if score #zs room matches 3 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 1 38 210 19 minecraft:air
execute if score #zs room matches 3 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 20 38 210 38 minecraft:air
execute if score #zs room matches 3 run fill 25 201 1 26 201 2 minecraft:red_sand
execute if score #zs room matches 3 run fill 27 201 2 27 201 4 minecraft:red_sand
execute if score #zs room matches 3 run fill 26 201 3 26 201 3 minecraft:red_sand
execute if score #zs room matches 3 run fill 24 201 6 26 201 6 minecraft:red_sand
execute if score #zs room matches 3 run fill 22 201 7 25 201 7 minecraft:red_sand
execute if score #zs room matches 3 run fill 21 201 8 24 201 8 minecraft:red_sand
execute if score #zs room matches 3 run fill 21 201 9 22 201 9 minecraft:red_sand
execute if score #zs room matches 3 run fill 28 201 20 32 201 24 minecraft:red_sand
execute if score #zs room matches 3 run fill 27 201 21 27 201 29 minecraft:red_sand
execute if score #zs room matches 3 run fill 26 201 22 26 201 28 minecraft:red_sand
execute if score #zs room matches 3 run fill 33 201 22 36 201 28 minecraft:red_sand
execute if score #zs room matches 3 run fill 28 201 25 29 201 25 minecraft:red_sand
execute if score #zs room matches 3 run fill 32 201 25 32 201 30 minecraft:red_sand
execute if score #zs room matches 3 run fill 28 201 26 28 201 30 minecraft:red_sand
execute if score #zs room matches 3 run fill 31 201 27 31 201 30 minecraft:red_sand
execute if score #zs room matches 3 run fill 5 201 28 5 201 34 minecraft:red_sand
execute if score #zs room matches 3 run fill 29 201 28 30 201 30 minecraft:red_sand
execute if score #zs room matches 3 run fill 2 201 29 4 201 29 minecraft:red_sand
execute if score #zs room matches 3 run fill 33 201 29 35 201 29 minecraft:red_sand
execute if score #zs room matches 3 run fill 1 201 30 2 201 30 minecraft:red_sand
execute if score #zs room matches 3 run fill 33 201 30 34 201 30 minecraft:red_sand
execute if score #zs room matches 3 run fill 1 201 31 1 201 32 minecraft:red_sand
execute if score #zs room matches 3 run fill 15 201 34 23 201 34 minecraft:red_sand
execute if score #zs room matches 3 run fill 6 201 35 9 201 35 minecraft:red_sand
execute if score #zs room matches 3 run fill 13 201 35 14 201 35 minecraft:red_sand
execute if score #zs room matches 3 run fill 19 201 35 20 201 35 minecraft:red_sand
execute if score #zs room matches 3 run fill 22 201 35 24 201 35 minecraft:red_sand
execute if score #zs room matches 3 run fill 2 201 36 2 201 37 minecraft:red_sand
execute if score #zs room matches 3 run fill 8 201 36 9 201 36 minecraft:red_sand
execute if score #zs room matches 3 run fill 13 201 36 13 201 41 minecraft:red_sand
execute if score #zs room matches 3 run fill 24 201 36 24 201 38 minecraft:red_sand
execute if score #zs room matches 3 run fill 3 201 37 4 201 37 minecraft:red_sand
execute if score #zs room matches 3 run fill 6 201 37 8 201 37 minecraft:red_sand
execute if score #zs room matches 3 run fill 10 201 37 12 201 41 minecraft:red_sand
execute if score #zs room matches 3 run fill 5 201 38 5 201 38 minecraft:red_sand
execute if score #zs room matches 3 run fill 9 201 38 9 201 42 minecraft:red_sand
execute if score #zs room matches 3 run fill 8 201 39 8 201 41 minecraft:red_sand
execute if score #zs room matches 3 run fill 14 201 40 18 201 40 minecraft:red_sand
execute if score #zs room matches 3 run fill 14 201 41 14 201 41 minecraft:red_sand
execute if score #zs room matches 3 run fill 18 201 41 18 201 41 minecraft:red_sand
execute if score #zs room matches 3 run fill 10 201 42 11 201 43 minecraft:red_sand
execute if score #zs room matches 3 run fill 21 201 1 24 201 5 minecraft:sandstone
execute if score #zs room matches 3 run fill 21 202 1 24 202 5 minecraft:red_sand
execute if score #zs room matches 3 run fill 25 201 3 25 201 3 minecraft:sandstone
execute if score #zs room matches 3 run fill 25 202 3 25 202 3 minecraft:red_sand
execute if score #zs room matches 3 run fill 21 201 6 23 201 6 minecraft:sandstone
execute if score #zs room matches 3 run fill 21 202 6 23 202 6 minecraft:red_sand
execute if score #zs room matches 3 run fill 21 201 7 21 201 7 minecraft:sandstone
execute if score #zs room matches 3 run fill 21 202 7 21 202 7 minecraft:red_sand
execute if score #zs room matches 3 run fill 2 201 31 2 201 35 minecraft:sandstone
execute if score #zs room matches 3 run fill 2 202 31 2 202 35 minecraft:red_sand
execute if score #zs room matches 3 run fill 4 201 32 4 201 34 minecraft:sandstone
execute if score #zs room matches 3 run fill 4 202 32 4 202 34 minecraft:red_sand
execute if score #zs room matches 3 run fill 1 201 33 1 201 33 minecraft:sandstone
execute if score #zs room matches 3 run fill 1 202 33 1 202 33 minecraft:red_sand
execute if score #zs room matches 3 run fill 3 201 35 3 201 36 minecraft:sandstone
execute if score #zs room matches 3 run fill 3 202 35 3 202 36 minecraft:red_sand
execute if score #zs room matches 3 run fill 5 201 35 5 201 37 minecraft:sandstone
execute if score #zs room matches 3 run fill 5 202 35 5 202 37 minecraft:red_sand
execute if score #zs room matches 3 run fill 15 201 35 18 201 35 minecraft:sandstone
execute if score #zs room matches 3 run fill 15 202 35 18 202 35 minecraft:red_sand
execute if score #zs room matches 3 run fill 21 201 35 21 201 38 minecraft:sandstone
execute if score #zs room matches 3 run fill 21 202 35 21 202 38 minecraft:red_sand
execute if score #zs room matches 3 run fill 4 201 36 4 201 36 minecraft:sandstone
execute if score #zs room matches 3 run fill 4 202 36 4 202 36 minecraft:red_sand
execute if score #zs room matches 3 run fill 6 201 36 7 201 36 minecraft:sandstone
execute if score #zs room matches 3 run fill 6 202 36 7 202 36 minecraft:red_sand
execute if score #zs room matches 3 run fill 14 201 36 14 201 39 minecraft:sandstone
execute if score #zs room matches 3 run fill 14 202 36 14 202 39 minecraft:red_sand
execute if score #zs room matches 3 run fill 18 201 36 20 201 38 minecraft:sandstone
execute if score #zs room matches 3 run fill 18 202 36 20 202 38 minecraft:red_sand
execute if score #zs room matches 3 run fill 22 201 36 23 201 38 minecraft:sandstone
execute if score #zs room matches 3 run fill 22 202 36 23 202 38 minecraft:red_sand
execute if score #zs room matches 3 run fill 15 201 39 19 201 39 minecraft:sandstone
execute if score #zs room matches 3 run fill 15 202 39 19 202 39 minecraft:red_sand
execute if score #zs room matches 3 run fill 3 201 32 3 202 34 minecraft:sandstone
execute if score #zs room matches 3 run fill 3 203 32 3 203 34 minecraft:red_sand
execute if score #zs room matches 3 run fill 4 201 35 4 202 35 minecraft:sandstone
execute if score #zs room matches 3 run fill 4 203 35 4 203 35 minecraft:red_sand
execute if score #zs room matches 3 run fill 15 201 36 17 202 38 minecraft:sandstone
execute if score #zs room matches 3 run fill 15 203 36 17 203 38 minecraft:red_sand
execute if score #zs room matches 3 run fill 33 201 1 38 206 3 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 33 207 1 38 207 3 minecraft:red_sand
execute if score #zs room matches 3 run fill 25 201 4 26 206 5 minecraft:terracotta
execute if score #zs room matches 3 run fill 25 207 4 26 207 5 minecraft:red_sand
execute if score #zs room matches 3 run fill 29 201 26 29 207 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 29 208 26 29 208 27 minecraft:red_sand
execute if score #zs room matches 3 run fill 3 201 30 4 207 31 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 3 208 30 4 208 31 minecraft:red_sand
execute if score #zs room matches 3 run fill 1 201 34 1 207 37 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 1 208 34 1 208 37 minecraft:red_sand
execute if score #zs room matches 3 run fill 10 201 54 11 207 55 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 10 208 54 11 208 55 minecraft:red_sand
execute if score #zs room matches 3 run fill 9 201 55 9 207 56 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 9 208 55 9 208 56 minecraft:red_sand
execute if score #zs room matches 3 run fill 10 201 56 10 207 56 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 10 208 56 10 208 56 minecraft:red_sand
execute if score #zs room matches 3 run fill 30 201 25 31 207 26 minecraft:terracotta
execute if score #zs room matches 3 run fill 30 208 25 31 208 26 minecraft:red_sand
execute if score #zs room matches 3 run fill 30 201 27 30 207 27 minecraft:terracotta
execute if score #zs room matches 3 run fill 30 208 27 30 208 27 minecraft:red_sand
execute if score #zs room matches 3 run fill 20 186 11 27 199 16 minecraft:sandstone
execute if score #zs room matches 3 run fill 29 186 11 39 199 16 minecraft:sandstone
execute if score #zs room matches 3 run fill 34 186 15 39 199 20 minecraft:sandstone
execute if score #zs room matches 3 run fill 21 186 12 26 186 15 minecraft:sandstone
execute if score #zs room matches 3 run fill 21 187 12 26 188 15 minecraft:sand
execute if score #zs room matches 3 run fill 21 189 12 26 201 15 minecraft:air
execute if score #zs room matches 3 run fill 30 186 12 38 186 15 minecraft:sandstone
execute if score #zs room matches 3 run fill 30 187 12 38 188 15 minecraft:sand
execute if score #zs room matches 3 run fill 30 189 12 38 201 15 minecraft:air
execute if score #zs room matches 3 run fill 35 186 16 38 186 19 minecraft:sandstone
execute if score #zs room matches 3 run fill 35 187 16 38 188 19 minecraft:sand
execute if score #zs room matches 4 run fill 35 189 16 38 201 19 minecraft:air
execute if score #zs room matches 5 positioned 17 201 53 run function rlk:room/prop/sd_rock
execute if score #zs room matches 6 positioned 26 201 18 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 7 positioned 18 201 44 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 8 positioned 26 201 32 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 9 positioned 13 201 45 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 9 positioned 14 201 51 run function rlk:room/prop/sd_palm
execute if score #zs room matches 9 positioned 37 201 26 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned 6 201 45 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 9 positioned 22 201 27 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 9 positioned 33 202 24 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 9 positioned 8 202 36 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned 23 201 16 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned 18 201 32 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 9 positioned 25 201 26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 29 201 37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 20 201 33 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 30 201 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 34 202 23 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 36 201 13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 26 201 17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 24 201 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 35 201 33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 21 203 35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 33 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 26 201 31 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 7 201 30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 27 201 19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 17 201 57 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 13 201 53 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 28 201 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 36 201 12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 14 201 24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 25 201 14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 16 201 23 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 11 201 29 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 35 201 11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 12 201 34 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 18 201 58 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 23 201 21 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 31 201 5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 run setblock 1 209 37 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 3 209 30 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 10 209 54 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 11 209 55 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 26 208 4 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 26 208 5 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 29 209 26 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 30 209 26 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 30 209 27 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 31 209 25 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 31 209 26 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 33 208 1 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 33 208 3 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 34 208 2 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 35 208 2 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 35 208 3 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 36 208 1 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 37 208 1 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 37 208 3 minecraft:dead_bush keep
return 10
