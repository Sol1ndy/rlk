# 구역 건설 (normal9_4, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 0 39 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 1 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:red_sand
execute if score #zs room matches 2 run fill 20 201 20 20 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 39 201 20 39 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 39 38 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 20 38 208 38 minecraft:air
execute if score #zs room matches 3 run fill 21 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:red_sand
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 40 201 19 58 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 40 201 1 58 208 18 minecraft:air
execute if score #zs room matches 3 run fill 40 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 32 200 3 35 200 6 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 33 200 26 37 200 27 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 50 200 1 53 200 3 minecraft:sandstone
execute if score #zs room matches 3 run fill 20 204 6 20 207 10 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 20 207 11 20 209 11 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 20 201 14 20 204 18 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 20 208 3 20 209 6 minecraft:sandstone
execute if score #zs room matches 3 run fill 20 203 0 24 205 0 minecraft:terracotta
execute if score #zs room matches 3 run fill 34 204 0 39 205 0 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 36 206 0 38 209 0 minecraft:terracotta
execute if score #zs room matches 3 run fill 31 201 0 34 202 0 minecraft:sandstone
execute if score #zs room matches 3 run fill 20 206 27 20 208 30 minecraft:sandstone
execute if score #zs room matches 3 run fill 20 208 35 20 208 38 minecraft:terracotta
execute if score #zs room matches 3 run fill 20 204 30 20 204 33 minecraft:terracotta
execute if score #zs room matches 3 run fill 20 210 39 20 210 39 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 20 210 28 20 210 32 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 20 203 28 20 204 30 minecraft:sandstone
execute if score #zs room matches 3 run fill 39 205 27 39 208 32 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 39 202 31 39 204 34 minecraft:terracotta
execute if score #zs room matches 3 run fill 39 206 26 39 206 30 minecraft:chiseled_sandstone
execute if score #zs room matches 3 run fill 39 209 33 39 210 37 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 32 209 39 37 210 39 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 28 204 39 32 207 39 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 26 209 39 28 210 39 minecraft:sandstone
execute if score #zs room matches 3 run fill 24 210 39 24 210 39 minecraft:sandstone
execute if score #zs room matches 3 run fill 59 205 12 59 207 17 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 59 202 10 59 203 11 minecraft:terracotta
execute if score #zs room matches 3 run fill 59 205 17 59 208 19 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 59 203 10 59 205 11 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 59 204 0 59 205 4 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 43 203 0 44 204 0 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 42 207 0 45 209 0 minecraft:sandstone
execute if score #zs room matches 3 run fill 56 202 0 56 205 0 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 47 210 0 51 210 0 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 46 204 0 50 206 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 47 201 19 47 202 19 minecraft:sandstone
execute if score #zs room matches 3 run fill 40 201 19 45 202 19 minecraft:sandstone
execute if score #zs room matches 3 run fill 43 203 19 47 204 19 minecraft:terracotta
execute if score #zs room matches 3 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 3 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 20 38 210 38 minecraft:air
execute if score #zs room matches 3 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 1 58 210 18 minecraft:air
execute if score #zs room matches 3 run fill 41 201 1 45 201 2 minecraft:red_sand
execute if score #zs room matches 3 run fill 40 201 2 40 201 4 minecraft:red_sand
execute if score #zs room matches 3 run fill 39 201 3 39 201 11 minecraft:red_sand
execute if score #zs room matches 3 run fill 41 201 3 41 201 3 minecraft:red_sand
execute if score #zs room matches 3 run fill 45 201 3 45 201 7 minecraft:red_sand
execute if score #zs room matches 3 run fill 38 201 4 38 201 10 minecraft:red_sand
execute if score #zs room matches 3 run fill 40 201 7 44 201 7 minecraft:red_sand
execute if score #zs room matches 3 run fill 56 201 7 58 201 8 minecraft:red_sand
execute if score #zs room matches 3 run fill 50 201 8 50 201 10 minecraft:red_sand
execute if score #zs room matches 3 run fill 54 201 8 55 201 10 minecraft:red_sand
execute if score #zs room matches 3 run fill 53 201 9 53 201 10 minecraft:red_sand
execute if score #zs room matches 3 run fill 56 201 9 56 201 9 minecraft:red_sand
execute if score #zs room matches 3 run fill 23 201 11 25 201 17 minecraft:red_sand
execute if score #zs room matches 3 run fill 56 201 11 56 201 18 minecraft:red_sand
execute if score #zs room matches 3 run fill 22 201 12 22 201 16 minecraft:red_sand
execute if score #zs room matches 3 run fill 26 201 15 28 201 16 minecraft:red_sand
execute if score #zs room matches 3 run fill 26 201 17 27 201 17 minecraft:red_sand
execute if score #zs room matches 3 run fill 57 201 18 58 201 18 minecraft:red_sand
execute if score #zs room matches 3 run fill 28 201 20 32 201 20 minecraft:red_sand
execute if score #zs room matches 3 run fill 28 201 21 28 201 26 minecraft:red_sand
execute if score #zs room matches 3 run fill 32 201 21 33 201 21 minecraft:red_sand
execute if score #zs room matches 3 run fill 33 201 22 33 201 25 minecraft:red_sand
execute if score #zs room matches 3 run fill 32 201 25 32 201 26 minecraft:red_sand
execute if score #zs room matches 3 run fill 29 201 26 31 201 26 minecraft:red_sand
execute if score #zs room matches 3 run fill 42 201 3 44 201 6 minecraft:sandstone
execute if score #zs room matches 3 run fill 42 202 3 44 202 6 minecraft:red_sand
execute if score #zs room matches 3 run fill 41 201 4 41 201 6 minecraft:sandstone
execute if score #zs room matches 3 run fill 41 202 4 41 202 6 minecraft:red_sand
execute if score #zs room matches 3 run fill 40 201 5 40 201 6 minecraft:sandstone
execute if score #zs room matches 3 run fill 40 202 5 40 202 6 minecraft:red_sand
execute if score #zs room matches 3 run fill 57 201 9 58 201 17 minecraft:sandstone
execute if score #zs room matches 3 run fill 57 202 9 58 202 17 minecraft:red_sand
execute if score #zs room matches 3 run fill 56 201 10 56 201 10 minecraft:sandstone
execute if score #zs room matches 3 run fill 56 202 10 56 202 10 minecraft:red_sand
execute if score #zs room matches 3 run fill 29 201 21 31 201 21 minecraft:sandstone
execute if score #zs room matches 3 run fill 29 202 21 31 202 21 minecraft:red_sand
execute if score #zs room matches 3 run fill 29 201 22 29 201 22 minecraft:sandstone
execute if score #zs room matches 3 run fill 29 202 22 29 202 22 minecraft:red_sand
execute if score #zs room matches 3 run fill 31 201 22 32 201 22 minecraft:sandstone
execute if score #zs room matches 3 run fill 31 202 22 32 202 22 minecraft:red_sand
execute if score #zs room matches 3 run fill 32 201 23 32 201 24 minecraft:sandstone
execute if score #zs room matches 3 run fill 32 202 23 32 202 24 minecraft:red_sand
execute if score #zs room matches 3 run fill 29 201 24 29 201 25 minecraft:sandstone
execute if score #zs room matches 3 run fill 29 202 24 29 202 25 minecraft:red_sand
execute if score #zs room matches 3 run fill 31 201 24 31 201 25 minecraft:sandstone
execute if score #zs room matches 3 run fill 31 202 24 31 202 25 minecraft:red_sand
execute if score #zs room matches 3 run fill 30 201 25 30 201 25 minecraft:sandstone
execute if score #zs room matches 3 run fill 30 202 25 30 202 25 minecraft:red_sand
execute if score #zs room matches 3 run fill 37 201 24 38 205 24 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 37 206 24 38 206 24 minecraft:red_sand
execute if score #zs room matches 3 run fill 37 201 21 38 205 23 minecraft:terracotta
execute if score #zs room matches 3 run fill 37 206 21 38 206 23 minecraft:red_sand
execute if score #zs room matches 3 run fill 30 201 22 30 207 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 30 208 22 30 208 23 minecraft:red_sand
execute if score #zs room matches 3 run fill 29 201 23 29 207 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 29 208 23 29 208 23 minecraft:red_sand
execute if score #zs room matches 3 run fill 31 201 23 31 207 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 31 208 23 31 208 23 minecraft:red_sand
execute if score #zs room matches 3 run fill 30 201 24 30 207 24 minecraft:terracotta
execute if score #zs room matches 3 run fill 30 208 24 30 208 24 minecraft:red_sand
execute if score #zs room matches 3 run fill 41 186 9 48 199 16 minecraft:sandstone
execute if score #zs room matches 3 run fill 50 186 12 54 199 19 minecraft:sandstone
execute if score #zs room matches 3 run fill 42 186 10 47 186 15 minecraft:sandstone
execute if score #zs room matches 3 run fill 42 187 10 47 188 15 minecraft:sand
execute if score #zs room matches 3 run fill 42 189 10 47 201 15 minecraft:air
execute if score #zs room matches 3 run fill 51 186 13 53 186 18 minecraft:sandstone
execute if score #zs room matches 3 run fill 51 187 13 53 188 18 minecraft:sand
execute if score #zs room matches 4 run fill 51 189 13 53 201 18 minecraft:air
execute if score #zs room matches 5 positioned 58 201 3 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 6 positioned 24 201 7 run function rlk:room/prop/sd_palm
execute if score #zs room matches 7 positioned 49 201 17 run function rlk:room/prop/sd_rock
execute if score #zs room matches 7 positioned 36 201 8 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 7 positioned 51 201 7 run function rlk:room/prop/sd_rock
execute if score #zs room matches 7 positioned 35 201 13 run function rlk:room/prop/sd_palm
execute if score #zs room matches 7 positioned 21 201 19 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned 34 201 28 run function rlk:room/prop/sd_rock
execute if score #zs room matches 7 positioned 31 201 29 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned 23 201 23 run function rlk:room/prop/sd_rock
execute if score #zs room matches 7 positioned 28 201 27 run function rlk:room/prop/sd_pots
execute if score #zs room matches 7 positioned 23 201 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 34 201 32 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 55 201 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 36 201 10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 26 201 3 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 44 202 1 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 33 201 2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 57 202 18 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 44 202 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 47 201 6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 37 201 7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 33 201 10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 43 201 14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 50 201 12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 58 202 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 25 201 28 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 run setblock 29 209 23 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 30 209 24 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 31 209 23 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 37 207 21 minecraft:dead_bush keep
return 8
