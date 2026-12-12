# 구역 건설 (levelup5_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 20 -1 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 21 -1 208 39 minecraft:air
execute if score #zs room matches 1 run fill -19 209 21 -1 209 39 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -20 200 40 -1 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 40 -20 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 40 -1 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 59 -2 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 40 -2 208 58 minecraft:air
execute if score #zs room matches 1 run fill -19 209 40 -2 209 58 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 0 201 20 18 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 0 201 39 18 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 0 201 21 18 208 38 minecraft:air
execute if score #zs room matches 1 run fill 0 209 21 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 13 200 25 15 200 27 minecraft:sandstone
execute if score #zs room matches 1 run fill -10 200 26 -9 200 29 minecraft:sand
execute if score #zs room matches 1 run fill -11 200 44 -7 200 47 minecraft:sandstone
execute if score #zs room matches 1 run fill -12 200 22 -8 200 24 minecraft:sand
execute if score #zs room matches 1 run fill -10 200 31 -8 200 32 minecraft:sandstone
execute if score #zs room matches 1 run fill 13 200 27 17 200 30 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -19 200 39 -18 200 41 minecraft:sand
execute if score #zs room matches 1 run fill -13 200 25 -9 200 26 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 209 32 -20 210 33 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 202 32 -20 202 32 minecraft:terracotta
execute if score #zs room matches 1 run fill -20 205 21 -20 206 22 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 208 30 -20 208 33 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 205 24 -20 206 26 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -16 209 20 -13 210 20 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -17 203 20 -17 204 20 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -10 205 20 -6 206 20 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -13 208 20 -9 210 20 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 207 20 -6 207 20 minecraft:sandstone
execute if score #zs room matches 1 run fill -18 201 20 -14 204 20 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -20 208 58 -20 210 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -20 205 46 -20 205 46 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -20 201 46 -20 204 50 minecraft:terracotta
execute if score #zs room matches 1 run fill -1 203 57 -1 203 57 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -1 208 47 -1 210 49 minecraft:sandstone
execute if score #zs room matches 1 run fill -1 205 58 -1 208 59 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -1 206 54 -1 209 57 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -12 201 59 -9 204 59 minecraft:sandstone
execute if score #zs room matches 1 run fill -13 208 59 -8 210 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -3 202 59 -3 204 59 minecraft:terracotta
execute if score #zs room matches 1 run fill -12 202 59 -7 205 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -10 207 59 -8 210 59 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 19 203 35 19 205 37 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 201 26 19 203 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 19 201 35 19 203 37 minecraft:terracotta
execute if score #zs room matches 1 run fill 19 204 36 19 206 39 minecraft:terracotta
execute if score #zs room matches 1 run fill 19 205 35 19 207 35 minecraft:sandstone
execute if score #zs room matches 1 run fill 7 205 20 8 206 20 minecraft:terracotta
execute if score #zs room matches 1 run fill 6 203 20 11 206 20 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 6 203 20 11 203 20 minecraft:terracotta
execute if score #zs room matches 1 run fill 11 207 20 14 210 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 4 208 20 9 208 20 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 9 210 39 13 210 39 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 5 202 39 10 203 39 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 3 208 39 6 210 39 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 9 202 39 12 202 39 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 6 204 39 7 207 39 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 2 201 39 6 201 39 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 20 -1 210 20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 21 -1 210 39 minecraft:air
execute if score #zs room matches 1 run fill -20 210 40 -20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -1 210 40 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 59 -2 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 40 -2 210 58 minecraft:air
execute if score #zs room matches 1 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 0 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 0 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 0 210 21 18 210 38 minecraft:air
execute if score #zs room matches 1 run fill -3 201 29 -3 201 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -4 201 30 -4 201 32 minecraft:red_sand
execute if score #zs room matches 1 run fill -2 201 30 2 201 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -5 201 31 -5 201 35 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 31 3 201 32 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 31 10 201 32 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 32 7 201 33 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 32 11 201 36 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 33 3 201 35 minecraft:red_sand
execute if score #zs room matches 1 run fill -4 201 34 -4 201 36 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 34 2 201 36 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 34 6 201 34 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 35 5 201 37 minecraft:red_sand
execute if score #zs room matches 1 run fill -3 201 36 -2 201 37 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 36 1 201 37 minecraft:red_sand
execute if score #zs room matches 1 run fill -1 201 37 -1 201 37 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 37 14 201 37 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 38 6 201 38 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 38 13 201 38 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 44 -16 201 50 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 46 -15 201 48 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 50 -17 201 50 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 51 -18 201 51 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 51 -13 201 53 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 52 -14 201 53 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 52 -11 201 53 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 53 -17 201 55 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 54 -18 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 54 -16 201 54 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 54 -11 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 55 -19 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill -3 201 31 1 201 35 minecraft:sandstone
execute if score #zs room matches 1 run fill -3 202 31 1 202 35 minecraft:red_sand
execute if score #zs room matches 1 run fill -4 201 33 -4 201 33 minecraft:sandstone
execute if score #zs room matches 1 run fill -4 202 33 -4 202 33 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 33 2 201 33 minecraft:sandstone
execute if score #zs room matches 1 run fill 2 202 33 2 202 33 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 33 10 201 38 minecraft:sandstone
execute if score #zs room matches 1 run fill 8 202 33 10 202 38 minecraft:red_sand
execute if score #zs room matches 1 run fill 7 201 34 7 201 38 minecraft:sandstone
execute if score #zs room matches 1 run fill 7 202 34 7 202 38 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 35 6 201 37 minecraft:sandstone
execute if score #zs room matches 1 run fill 6 202 35 6 202 37 minecraft:red_sand
execute if score #zs room matches 1 run fill -1 201 36 -1 201 36 minecraft:sandstone
execute if score #zs room matches 1 run fill -1 202 36 -1 202 36 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 37 11 201 38 minecraft:sandstone
execute if score #zs room matches 1 run fill 11 202 37 11 202 38 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 46 -17 201 49 minecraft:sandstone
execute if score #zs room matches 1 run fill -19 202 46 -17 202 49 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 54 -12 201 58 minecraft:sandstone
execute if score #zs room matches 1 run fill -15 202 54 -12 202 58 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 55 -16 201 58 minecraft:sandstone
execute if score #zs room matches 1 run fill -16 202 55 -16 202 58 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 56 -17 201 58 minecraft:sandstone
execute if score #zs room matches 1 run fill -17 202 56 -17 202 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 25 11 207 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 11 208 25 11 208 27 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 26 10 207 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 10 208 26 10 208 27 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 26 12 207 26 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 12 208 26 12 208 26 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 33 5 207 33 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 4 208 33 5 208 33 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 42 -17 207 45 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -19 208 42 -17 208 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 25 12 207 25 minecraft:terracotta
execute if score #zs room matches 1 run fill 12 208 25 12 208 25 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 34 5 207 34 minecraft:terracotta
execute if score #zs room matches 1 run fill 4 208 34 5 208 34 minecraft:red_sand
execute if score #zs room matches 1 run fill -1 186 20 5 199 28 minecraft:sandstone
execute if score #zs room matches 1 run fill -9 186 39 -3 199 44 minecraft:sandstone
execute if score #zs room matches 1 run fill -11 186 42 -8 199 50 minecraft:sandstone
execute if score #zs room matches 1 run fill -9 186 43 -6 199 51 minecraft:sandstone
execute if score #zs room matches 1 run fill -7 186 46 -3 199 51 minecraft:sandstone
execute if score #zs room matches 1 run fill -9 186 53 -3 199 59 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 186 21 4 186 27 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 187 21 4 188 27 minecraft:sand
execute if score #zs room matches 1 run fill 0 189 21 4 201 27 minecraft:air
execute if score #zs room matches 1 run fill -8 186 40 -4 186 43 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 187 40 -4 188 43 minecraft:sand
execute if score #zs room matches 1 run fill -8 189 40 -4 201 43 minecraft:air
execute if score #zs room matches 1 run fill -10 186 43 -9 186 49 minecraft:sandstone
execute if score #zs room matches 1 run fill -10 187 43 -9 188 49 minecraft:sand
execute if score #zs room matches 1 run fill -10 189 43 -9 201 49 minecraft:air
execute if score #zs room matches 1 run fill -8 186 44 -7 186 50 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 187 44 -7 188 50 minecraft:sand
execute if score #zs room matches 1 run fill -8 189 44 -7 201 50 minecraft:air
execute if score #zs room matches 1 run fill -6 186 47 -4 186 50 minecraft:sandstone
execute if score #zs room matches 1 run fill -6 187 47 -4 188 50 minecraft:sand
execute if score #zs room matches 1 run fill -6 189 47 -4 201 50 minecraft:air
execute if score #zs room matches 1 run fill -8 186 54 -4 186 58 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 187 54 -4 188 58 minecraft:sand
execute if score #zs room matches 2 run fill -8 189 54 -4 201 58 minecraft:air
execute if score #zs room matches 3 positioned -3 201 42 run function rlk:room/prop/sd_rock
execute if score #zs room matches 4 positioned 1 201 28 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 5 positioned -13 201 46 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 6 positioned -4 202 35 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned 14 201 23 run function rlk:room/prop/sd_rock
execute if score #zs room matches 8 positioned -3 201 25 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned -10 201 35 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 9 positioned 6 201 29 run function rlk:room/prop/sd_rock
execute if score #zs room matches 9 positioned -17 201 36 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned 8 201 21 run function rlk:room/prop/sd_rock
execute if score #zs room matches 9 positioned -19 202 55 run function rlk:room/prop/sd_rock
execute if score #zs room matches 9 positioned 15 201 28 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 9 positioned 11 201 30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -8 201 53 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -7 201 45 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -18 202 50 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -6 201 53 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -3 201 49 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -16 201 28 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -15 202 48 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -15 202 52 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -16 201 30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 0 203 33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -8 201 41 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -2 201 49 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -12 201 47 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -19 201 30 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -18 202 56 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -18 201 41 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 run setblock -19 209 43 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock -18 209 42 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 4 209 34 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 5 209 34 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 10 209 26 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 11 209 27 minecraft:dead_bush keep
return 10
