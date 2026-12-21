# 구역 건설 (first10_3, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 21 19 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 40 19 200 59 minecraft:red_sand
execute if score #zs room matches 2 run fill 0 201 40 0 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 59 19 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 40 19 208 58 minecraft:air
execute if score #zs room matches 2 run fill 1 209 40 19 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 20 39 200 39 minecraft:red_sand
execute if score #zs room matches 3 run fill 39 201 20 39 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 20 201 20 38 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 20 201 21 38 208 39 minecraft:air
execute if score #zs room matches 3 run fill 20 209 21 38 209 39 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 40 39 200 59 minecraft:red_sand
execute if score #zs room matches 4 run fill 39 201 40 39 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 20 201 59 38 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 20 201 40 38 208 58 minecraft:air
execute if score #zs room matches 4 run fill 20 209 40 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 1 200 40 5 200 41 minecraft:sandstone
execute if score #zs room matches 5 run fill 2 200 50 4 200 51 minecraft:sand
execute if score #zs room matches 5 run fill 16 200 53 19 200 56 minecraft:sandstone
execute if score #zs room matches 5 run fill 10 200 27 11 200 29 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 5 200 55 8 200 57 minecraft:sandstone
execute if score #zs room matches 5 run fill 1 200 55 4 200 58 minecraft:sand
execute if score #zs room matches 5 run fill 0 210 21 0 210 26 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 0 208 29 0 209 33 minecraft:sandstone
execute if score #zs room matches 5 run fill 0 204 36 0 207 37 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 0 202 20 0 202 20 minecraft:sandstone
execute if score #zs room matches 5 run fill 12 210 20 16 210 20 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 17 201 20 19 203 20 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 10 208 20 14 210 20 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 3 203 20 8 206 20 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 12 201 20 14 201 20 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 0 209 55 0 209 57 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 0 205 53 0 206 53 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 0 201 51 0 202 51 minecraft:sandstone
execute if score #zs room matches 5 run fill 0 201 48 0 202 52 minecraft:sandstone
execute if score #zs room matches 5 run fill 0 202 47 0 204 48 minecraft:terracotta
execute if score #zs room matches 5 run fill 0 201 41 0 204 45 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 9 206 59 10 208 59 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 10 203 59 10 203 59 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 9 206 59 12 209 59 minecraft:terracotta
execute if score #zs room matches 5 run fill 0 210 59 5 210 59 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 39 201 26 39 202 29 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 39 210 28 39 210 32 minecraft:sandstone
execute if score #zs room matches 5 run fill 39 207 35 39 209 35 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 39 204 34 39 207 34 minecraft:sandstone
execute if score #zs room matches 5 run fill 34 201 20 35 203 20 minecraft:sandstone
execute if score #zs room matches 5 run fill 37 209 20 39 210 20 minecraft:terracotta
execute if score #zs room matches 5 run fill 34 206 20 37 208 20 minecraft:sandstone
execute if score #zs room matches 5 run fill 20 201 20 23 204 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 39 201 20 39 202 20 minecraft:terracotta
execute if score #zs room matches 5 run fill 25 207 20 29 208 20 minecraft:terracotta
execute if score #zs room matches 5 run fill 39 210 46 39 210 51 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 39 205 51 39 205 56 minecraft:sandstone
execute if score #zs room matches 5 run fill 39 201 54 39 203 59 minecraft:terracotta
execute if score #zs room matches 5 run fill 39 206 48 39 209 51 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 39 202 41 39 205 46 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 33 203 59 37 206 59 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 26 206 59 27 206 59 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 25 201 59 29 203 59 minecraft:sandstone
execute if score #zs room matches 5 run fill 24 201 59 29 201 59 minecraft:sandstone
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 21 19 210 39 minecraft:air
execute if score #zs room matches 5 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 59 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 40 19 210 58 minecraft:air
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 21 38 210 39 minecraft:air
execute if score #zs room matches 5 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 40 38 210 58 minecraft:air
execute if score #zs room matches 5 run fill 4 201 21 6 201 21 minecraft:red_sand
execute if score #zs room matches 5 run fill 18 201 21 18 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill 23 201 21 23 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill 19 201 25 19 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill 20 201 26 20 201 27 minecraft:red_sand
execute if score #zs room matches 5 run fill 24 201 26 25 201 26 minecraft:red_sand
execute if score #zs room matches 5 run fill 21 201 27 24 201 27 minecraft:red_sand
execute if score #zs room matches 5 run fill 4 201 30 6 201 31 minecraft:red_sand
execute if score #zs room matches 5 run fill 2 201 31 3 201 32 minecraft:red_sand
execute if score #zs room matches 5 run fill 7 201 31 8 201 32 minecraft:red_sand
execute if score #zs room matches 5 run fill 1 201 32 1 201 35 minecraft:red_sand
execute if score #zs room matches 5 run fill 6 201 32 6 201 32 minecraft:red_sand
execute if score #zs room matches 5 run fill 9 201 32 9 201 35 minecraft:red_sand
execute if score #zs room matches 5 run fill 2 201 33 2 201 33 minecraft:red_sand
execute if score #zs room matches 5 run fill 8 201 33 8 201 33 minecraft:red_sand
execute if score #zs room matches 5 run fill 10 201 33 10 201 39 minecraft:red_sand
execute if score #zs room matches 5 run fill 11 201 35 11 201 37 minecraft:red_sand
execute if score #zs room matches 5 run fill 1 201 37 1 201 39 minecraft:red_sand
execute if score #zs room matches 5 run fill 9 201 37 9 201 40 minecraft:red_sand
execute if score #zs room matches 5 run fill 2 201 39 8 201 39 minecraft:red_sand
execute if score #zs room matches 5 run fill 29 201 41 31 201 42 minecraft:red_sand
execute if score #zs room matches 5 run fill 27 201 42 28 201 42 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 42 33 201 42 minecraft:red_sand
execute if score #zs room matches 5 run fill 9 201 43 10 201 51 minecraft:red_sand
execute if score #zs room matches 5 run fill 27 201 43 27 201 48 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 43 33 201 48 minecraft:red_sand
execute if score #zs room matches 5 run fill 11 201 44 11 201 50 minecraft:red_sand
execute if score #zs room matches 5 run fill 26 201 44 26 201 46 minecraft:red_sand
execute if score #zs room matches 5 run fill 12 201 45 12 201 49 minecraft:red_sand
execute if score #zs room matches 5 run fill 4 201 47 8 201 47 minecraft:red_sand
execute if score #zs room matches 5 run fill 4 201 48 4 201 49 minecraft:red_sand
execute if score #zs room matches 5 run fill 7 201 48 8 201 51 minecraft:red_sand
execute if score #zs room matches 5 run fill 28 201 48 32 201 48 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 49 31 201 49 minecraft:red_sand
execute if score #zs room matches 5 run fill 5 201 50 6 201 50 minecraft:red_sand
execute if score #zs room matches 5 run fill 6 201 51 6 201 51 minecraft:red_sand
execute if score #zs room matches 5 run fill 19 201 21 20 201 21 minecraft:sandstone
execute if score #zs room matches 5 run fill 19 202 21 20 202 21 minecraft:red_sand
execute if score #zs room matches 5 run fill 22 201 21 22 201 26 minecraft:sandstone
execute if score #zs room matches 5 run fill 22 202 21 22 202 26 minecraft:red_sand
execute if score #zs room matches 5 run fill 5 201 22 5 201 22 minecraft:sandstone
execute if score #zs room matches 5 run fill 5 202 22 5 202 22 minecraft:red_sand
execute if score #zs room matches 5 run fill 19 201 22 19 201 24 minecraft:sandstone
execute if score #zs room matches 5 run fill 19 202 22 19 202 24 minecraft:red_sand
execute if score #zs room matches 5 run fill 20 201 25 20 201 25 minecraft:sandstone
execute if score #zs room matches 5 run fill 20 202 25 20 202 25 minecraft:red_sand
execute if score #zs room matches 5 run fill 21 201 26 21 201 26 minecraft:sandstone
execute if score #zs room matches 5 run fill 21 202 26 21 202 26 minecraft:red_sand
execute if score #zs room matches 5 run fill 23 201 26 23 201 26 minecraft:sandstone
execute if score #zs room matches 5 run fill 23 202 26 23 202 26 minecraft:red_sand
execute if score #zs room matches 5 run fill 5 201 32 5 201 32 minecraft:sandstone
execute if score #zs room matches 5 run fill 5 202 32 5 202 32 minecraft:red_sand
execute if score #zs room matches 5 run fill 6 201 33 7 201 38 minecraft:sandstone
execute if score #zs room matches 5 run fill 6 202 33 7 202 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 2 201 34 3 201 38 minecraft:sandstone
execute if score #zs room matches 6 run fill 2 202 34 3 202 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 5 201 34 5 201 38 minecraft:sandstone
execute if score #zs room matches 6 run fill 5 202 34 5 202 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 8 201 34 8 201 38 minecraft:sandstone
execute if score #zs room matches 6 run fill 8 202 34 8 202 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 4 201 35 4 201 38 minecraft:sandstone
execute if score #zs room matches 6 run fill 4 202 35 4 202 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 1 201 36 1 201 36 minecraft:sandstone
execute if score #zs room matches 6 run fill 1 202 36 1 202 36 minecraft:red_sand
execute if score #zs room matches 6 run fill 9 201 36 9 201 36 minecraft:sandstone
execute if score #zs room matches 6 run fill 9 202 36 9 202 36 minecraft:red_sand
execute if score #zs room matches 6 run fill 28 201 43 32 201 47 minecraft:sandstone
execute if score #zs room matches 6 run fill 28 202 43 32 202 47 minecraft:red_sand
execute if score #zs room matches 6 run fill 4 201 22 4 201 22 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 4 202 22 4 202 22 minecraft:red_sand
execute if score #zs room matches 6 run fill 6 201 22 6 201 22 minecraft:terracotta
execute if score #zs room matches 6 run fill 6 202 22 6 202 22 minecraft:red_sand
execute if score #zs room matches 6 run fill 21 201 21 21 202 25 minecraft:sandstone
execute if score #zs room matches 6 run fill 21 203 21 21 203 25 minecraft:red_sand
execute if score #zs room matches 6 run fill 20 201 22 20 202 24 minecraft:sandstone
execute if score #zs room matches 6 run fill 20 203 22 20 203 24 minecraft:red_sand
execute if score #zs room matches 6 run fill 5 201 23 5 202 23 minecraft:sandstone
execute if score #zs room matches 6 run fill 5 203 23 5 203 23 minecraft:red_sand
execute if score #zs room matches 6 run fill 4 201 23 4 202 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 4 203 23 4 203 23 minecraft:red_sand
execute if score #zs room matches 6 run fill 6 201 23 6 202 23 minecraft:terracotta
execute if score #zs room matches 6 run fill 6 203 23 6 203 23 minecraft:red_sand
execute if score #zs room matches 6 run fill 4 201 24 5 203 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 4 204 24 5 204 27 minecraft:red_sand
execute if score #zs room matches 6 run fill 9 201 24 9 203 28 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 9 204 24 9 204 28 minecraft:red_sand
execute if score #zs room matches 6 run fill 6 201 26 8 203 28 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 6 204 26 8 204 28 minecraft:red_sand
execute if score #zs room matches 6 run fill 6 201 24 8 203 25 minecraft:terracotta
execute if score #zs room matches 6 run fill 6 204 24 8 204 25 minecraft:red_sand
execute if score #zs room matches 6 run fill 4 201 28 5 203 28 minecraft:terracotta
execute if score #zs room matches 6 run fill 4 204 28 5 204 28 minecraft:red_sand
execute if score #zs room matches 6 run fill 34 201 30 35 205 31 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 34 206 30 35 206 31 minecraft:red_sand
execute if score #zs room matches 6 run fill 29 201 49 29 206 50 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 29 207 49 29 207 50 minecraft:red_sand
execute if score #zs room matches 6 run fill 12 201 50 13 206 51 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 12 207 50 13 207 51 minecraft:red_sand
execute if score #zs room matches 6 run fill 30 201 50 30 206 50 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 30 207 50 30 207 50 minecraft:red_sand
execute if score #zs room matches 6 run fill 1 201 52 2 206 53 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 1 207 52 2 207 53 minecraft:red_sand
execute if score #zs room matches 6 run fill 3 201 54 3 206 54 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 3 207 54 3 207 54 minecraft:red_sand
execute if score #zs room matches 6 run fill 30 201 49 30 206 49 minecraft:terracotta
execute if score #zs room matches 6 run fill 30 207 49 30 207 49 minecraft:red_sand
execute if score #zs room matches 6 run fill 3 201 52 3 206 53 minecraft:terracotta
execute if score #zs room matches 6 run fill 3 207 52 3 207 53 minecraft:red_sand
execute if score #zs room matches 6 run fill 1 201 54 2 206 54 minecraft:terracotta
execute if score #zs room matches 6 run fill 1 207 54 2 207 54 minecraft:red_sand
execute if score #zs room matches 6 run fill 27 201 29 27 207 30 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 27 208 29 27 208 30 minecraft:red_sand
execute if score #zs room matches 6 run fill 25 201 30 26 207 31 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 25 208 30 26 208 31 minecraft:red_sand
execute if score #zs room matches 6 run fill 4 201 32 4 207 33 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 4 208 32 4 208 33 minecraft:red_sand
execute if score #zs room matches 6 run fill 3 201 33 3 207 33 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 3 208 33 3 208 33 minecraft:red_sand
execute if score #zs room matches 6 run fill 5 201 33 5 207 33 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 5 208 33 5 208 33 minecraft:red_sand
execute if score #zs room matches 6 run fill 5 201 48 6 207 49 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 5 208 48 6 208 49 minecraft:red_sand
execute if score #zs room matches 6 run fill 26 201 29 26 207 29 minecraft:terracotta
execute if score #zs room matches 6 run fill 26 208 29 26 208 29 minecraft:red_sand
execute if score #zs room matches 6 run fill 4 201 34 4 207 34 minecraft:terracotta
execute if score #zs room matches 6 run fill 4 208 34 4 208 34 minecraft:red_sand
execute if score #zs room matches 6 run fill 21 201 58 23 207 58 minecraft:terracotta
execute if score #zs room matches 6 run fill 21 208 58 23 208 58 minecraft:red_sand
execute if score #zs room matches 6 positioned 5 201 41 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned 20 201 55 run function rlk:room/prop/sd_palm
execute if score #zs room matches 6 positioned 36 201 35 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 6 positioned 10 201 55 run function rlk:room/prop/sd_pots
execute if score #zs room matches 6 positioned 14 201 48 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned 17 201 34 run function rlk:room/prop/sd_palm
execute if score #zs room matches 6 positioned 15 201 52 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 6 positioned 1 201 43 run function rlk:room/prop/sd_rock
execute if score #zs room matches 6 positioned 32 201 34 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 6 positioned 38 201 43 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned 20 201 46 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 6 positioned 33 201 55 run function rlk:room/prop/sd_palm
execute if score #zs room matches 6 positioned 13 201 30 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 6 positioned 21 201 49 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 6 positioned 37 201 56 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 6 positioned 36 201 37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 25 201 32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 13 201 47 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 6 202 50 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 24 201 43 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 18 201 49 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 14 201 34 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 2 203 37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 35 201 21 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 6 201 52 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 21 201 49 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 2 203 35 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 33 201 26 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 27 202 45 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 33 201 41 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 19 201 30 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 26 201 52 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 6 202 32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 11 201 31 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 4 205 26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 14 201 41 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 33 201 41 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 26 201 42 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 24 201 37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 16 201 42 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 2 202 39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 run setblock 1 208 54 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 3 208 53 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 4 209 34 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 5 209 48 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 13 208 51 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 23 209 58 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 25 209 30 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 26 209 29 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 26 209 30 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 30 208 50 minecraft:dead_bush keep
return 7
