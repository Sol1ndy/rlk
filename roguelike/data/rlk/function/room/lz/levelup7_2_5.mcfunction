# 구역 건설 (levelup7_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 20 -1 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 21 -1 208 39 minecraft:air
execute if score #zs room matches 1 run fill -19 209 21 -1 209 39 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -20 200 40 -1 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 40 -20 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 59 -1 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 40 -1 208 58 minecraft:air
execute if score #zs room matches 1 run fill -19 209 40 -1 209 58 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 0 201 20 18 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 0 201 21 18 208 39 minecraft:air
execute if score #zs room matches 1 run fill 0 209 21 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 40 19 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 201 40 19 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 0 201 59 18 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 0 201 40 18 208 58 minecraft:air
execute if score #zs room matches 1 run fill 0 209 40 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -10 200 21 -7 200 24 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -10 200 40 -6 200 42 minecraft:sandstone
execute if score #zs room matches 1 run fill 13 200 37 15 200 39 minecraft:sandstone
execute if score #zs room matches 1 run fill -7 200 31 -3 200 32 minecraft:sandstone
execute if score #zs room matches 1 run fill -18 200 30 -17 200 32 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -11 200 22 -9 200 25 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 208 22 -20 209 25 minecraft:terracotta
execute if score #zs room matches 1 run fill -20 209 29 -20 210 32 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -20 203 31 -20 206 35 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 210 20 -20 210 24 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 208 36 -20 209 36 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -16 204 20 -15 207 20 minecraft:terracotta
execute if score #zs room matches 1 run fill -20 201 20 -19 201 20 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -5 206 20 -3 209 20 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 205 20 -18 208 20 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -20 201 54 -20 202 57 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -20 206 50 -20 208 51 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -20 207 53 -20 207 54 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -20 209 54 -20 209 58 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -20 210 54 -20 210 57 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -20 201 44 -20 201 48 minecraft:sandstone
execute if score #zs room matches 1 run fill -18 201 59 -13 201 59 minecraft:sandstone
execute if score #zs room matches 1 run fill -10 203 59 -7 205 59 minecraft:terracotta
execute if score #zs room matches 1 run fill -18 206 59 -14 206 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -12 210 59 -10 210 59 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 19 204 28 19 206 29 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 19 202 24 19 203 25 minecraft:terracotta
execute if score #zs room matches 1 run fill 19 201 26 19 201 30 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 206 35 19 206 38 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 208 24 19 208 24 minecraft:sandstone
execute if score #zs room matches 1 run fill 5 209 20 5 210 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 3 203 20 7 204 20 minecraft:sandstone
execute if score #zs room matches 1 run fill 7 208 20 9 209 20 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 19 203 44 19 205 48 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 19 203 54 19 204 55 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 19 208 55 19 210 59 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 19 203 59 19 204 59 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 14 210 59 17 210 59 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 6 201 59 9 203 59 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 4 204 59 5 205 59 minecraft:sandstone
execute if score #zs room matches 1 run fill 16 204 59 19 205 59 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 9 204 59 14 206 59 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 20 -1 210 20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 21 -1 210 39 minecraft:air
execute if score #zs room matches 1 run fill -20 210 40 -20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 59 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 40 -1 210 58 minecraft:air
execute if score #zs room matches 1 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 0 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 0 210 21 18 210 39 minecraft:air
execute if score #zs room matches 1 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 0 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 0 210 40 18 210 58 minecraft:air
execute if score #zs room matches 1 run fill 3 201 24 3 201 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 26 -8 201 26 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 26 2 201 28 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 26 10 201 26 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 27 -10 201 32 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 201 27 -7 201 27 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 27 10 201 28 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 201 28 -8 201 32 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 29 4 201 30 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 29 9 201 30 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 30 7 201 31 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 32 -9 201 32 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 42 12 201 43 minecraft:red_sand
execute if score #zs room matches 1 run fill -7 201 43 -5 201 43 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 43 9 201 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 13 201 43 13 201 49 minecraft:red_sand
execute if score #zs room matches 1 run fill -5 201 44 -5 201 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 44 5 201 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 44 8 201 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 44 10 201 44 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 45 -11 201 49 minecraft:red_sand
execute if score #zs room matches 1 run fill -4 201 45 0 201 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 45 11 201 50 minecraft:red_sand
execute if score #zs room matches 1 run fill -3 201 46 0 201 51 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 49 12 201 50 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 50 -10 201 50 minecraft:red_sand
execute if score #zs room matches 1 run fill -4 201 50 -4 201 51 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 51 -5 201 51 minecraft:red_sand
execute if score #zs room matches 1 run fill -14 201 52 -14 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill -1 201 52 0 201 53 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 53 -13 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 56 -15 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 27 -9 201 31 minecraft:sandstone
execute if score #zs room matches 1 run fill -9 202 27 -9 202 31 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 27 8 201 28 minecraft:sandstone
execute if score #zs room matches 1 run fill 4 202 27 8 202 28 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 29 7 201 29 minecraft:sandstone
execute if score #zs room matches 1 run fill 5 202 29 7 202 29 minecraft:red_sand
execute if score #zs room matches 1 run fill -7 201 44 -6 201 44 minecraft:sandstone
execute if score #zs room matches 1 run fill -7 202 44 -6 202 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 44 12 201 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 11 202 44 12 202 44 minecraft:red_sand
execute if score #zs room matches 1 run fill -5 201 45 -5 201 45 minecraft:sandstone
execute if score #zs room matches 1 run fill -5 202 45 -5 202 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 45 12 201 48 minecraft:sandstone
execute if score #zs room matches 1 run fill 12 202 45 12 202 48 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 46 -10 201 49 minecraft:sandstone
execute if score #zs room matches 1 run fill -10 202 46 -10 202 49 minecraft:red_sand
execute if score #zs room matches 1 run fill -4 201 46 -4 201 49 minecraft:sandstone
execute if score #zs room matches 1 run fill -4 202 46 -4 202 49 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 49 -9 201 50 minecraft:sandstone
execute if score #zs room matches 1 run fill -9 202 49 -9 202 50 minecraft:red_sand
execute if score #zs room matches 1 run fill -5 201 49 -5 201 50 minecraft:sandstone
execute if score #zs room matches 1 run fill -5 202 49 -5 202 50 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 201 50 -6 201 50 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 202 50 -6 202 50 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 201 45 -6 202 47 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 203 45 -6 203 47 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 46 -9 202 48 minecraft:sandstone
execute if score #zs room matches 1 run fill -9 203 46 -9 203 48 minecraft:red_sand
execute if score #zs room matches 1 run fill -5 201 46 -5 202 48 minecraft:sandstone
execute if score #zs room matches 1 run fill -5 203 46 -5 203 48 minecraft:red_sand
execute if score #zs room matches 1 run fill -6 201 48 -6 202 49 minecraft:sandstone
execute if score #zs room matches 1 run fill -6 203 48 -6 203 49 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 43 -8 207 44 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -9 208 43 -8 208 44 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 44 -10 207 45 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -10 208 44 -10 208 45 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 45 -9 207 45 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -9 208 45 -9 208 45 minecraft:red_sand
execute if score #zs room matches 1 run fill -5 201 24 -4 207 25 minecraft:terracotta
execute if score #zs room matches 1 run fill -5 208 24 -4 208 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 201 48 -7 207 49 minecraft:terracotta
execute if score #zs room matches 1 run fill -8 208 48 -7 208 49 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 186 20 -12 199 30 minecraft:sandstone
execute if score #zs room matches 1 run fill -16 186 32 -12 199 40 minecraft:sandstone
execute if score #zs room matches 1 run fill 15 186 39 19 199 50 minecraft:sandstone
execute if score #zs room matches 1 run fill 2 186 46 9 199 53 minecraft:sandstone
execute if score #zs room matches 1 run fill -15 186 21 -13 186 29 minecraft:sandstone
execute if score #zs room matches 1 run fill -15 187 21 -13 188 29 minecraft:sand
execute if score #zs room matches 1 run fill -15 189 21 -13 201 29 minecraft:air
execute if score #zs room matches 1 run fill -15 186 33 -13 186 39 minecraft:sandstone
execute if score #zs room matches 1 run fill -15 187 33 -13 188 39 minecraft:sand
execute if score #zs room matches 1 run fill -15 189 33 -13 201 39 minecraft:air
execute if score #zs room matches 1 run fill 16 186 40 18 186 49 minecraft:sandstone
execute if score #zs room matches 1 run fill 16 187 40 18 188 49 minecraft:sand
execute if score #zs room matches 1 run fill 16 189 40 18 201 49 minecraft:air
execute if score #zs room matches 1 run fill 3 186 47 8 186 52 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 187 47 8 188 52 minecraft:sand
execute if score #zs room matches 2 run fill 3 189 47 8 201 52 minecraft:air
execute if score #zs room matches 3 positioned 10 201 34 run function rlk:room/prop/sd_palm
execute if score #zs room matches 4 positioned -12 201 26 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned -12 201 38 run function rlk:room/prop/sd_rock
execute if score #zs room matches 6 positioned 10 201 57 run function rlk:room/prop/sd_rock
execute if score #zs room matches 7 positioned -8 201 21 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned -3 201 52 run function rlk:room/prop/sd_pots
execute if score #zs room matches 9 positioned -8 201 35 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 10 positioned 9 201 38 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 10 positioned 11 201 51 run function rlk:room/prop/sd_rock
execute if score #zs room matches 10 positioned -19 201 33 run function rlk:room/prop/sd_rock
execute if score #zs room matches 10 positioned -11 201 51 run function rlk:room/prop/sd_pots
execute if score #zs room matches 10 positioned 0 201 31 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 10 positioned 18 201 58 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 10 positioned -7 201 28 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 10 positioned 13 201 58 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 1 201 28 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -11 201 24 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -16 201 39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 1 201 27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -9 202 26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -17 201 45 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -16 201 46 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -14 202 57 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 2 201 38 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -5 201 56 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -8 204 45 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 14 201 21 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 5 203 27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 4 201 22 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 6 203 29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 0 202 45 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 9 202 30 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 8 201 54 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 1 201 31 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -11 201 58 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 run setblock -10 209 44 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -10 209 45 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -8 209 44 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -8 209 48 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -7 209 48 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -5 209 24 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -4 209 24 minecraft:dead_bush keep
return 11
