# 구역 건설 (levelup1_7, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 0 59 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 40 201 0 40 214 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 59 201 0 59 214 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 0 58 214 0 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 41 201 1 58 213 19 minecraft:air
execute if score #zs room matches 2 run fill 41 214 1 58 214 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 20 59 200 39 minecraft:red_sand
execute if score #zs room matches 2 run fill 40 201 20 40 214 39 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 59 201 20 59 214 39 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 41 201 39 58 214 39 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 41 201 20 58 213 38 minecraft:air
execute if score #zs room matches 3 run fill 41 214 20 58 214 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 44 205 13 48 205 16 minecraft:sand
execute if score #zs room matches 3 run fill 46 205 20 47 205 21 minecraft:sandstone
execute if score #zs room matches 3 run fill 51 205 34 53 205 36 minecraft:sandstone
execute if score #zs room matches 3 run fill 42 205 30 46 205 31 minecraft:sand
execute if score #zs room matches 3 run fill 40 213 4 40 213 9 minecraft:terracotta
execute if score #zs room matches 3 run fill 40 213 6 40 215 7 minecraft:terracotta
execute if score #zs room matches 3 run fill 40 207 13 40 210 18 minecraft:chiseled_sandstone
execute if score #zs room matches 3 run fill 40 215 3 40 215 4 minecraft:terracotta
execute if score #zs room matches 3 run fill 40 202 3 40 204 6 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 40 205 5 40 205 5 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 59 205 12 59 205 15 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 59 214 5 59 215 9 minecraft:chiseled_sandstone
execute if score #zs room matches 3 run fill 59 211 14 59 214 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 47 212 0 49 214 0 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 49 201 0 52 202 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 48 212 0 48 215 0 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 53 204 0 55 206 0 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 40 201 21 40 201 26 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 40 207 23 40 210 23 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 40 215 20 40 215 24 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 40 204 21 40 205 22 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 40 201 21 40 201 26 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 40 204 22 40 206 24 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 59 209 24 59 209 25 minecraft:terracotta
execute if score #zs room matches 3 run fill 59 203 23 59 206 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 59 215 31 59 215 31 minecraft:chiseled_sandstone
execute if score #zs room matches 3 run fill 59 205 29 59 206 34 minecraft:chiseled_sandstone
execute if score #zs room matches 3 run fill 59 204 24 59 204 29 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 56 209 39 57 209 39 minecraft:chiseled_sandstone
execute if score #zs room matches 3 run fill 47 207 39 51 207 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 40 215 39 42 215 39 minecraft:sandstone
execute if score #zs room matches 3 run fill 50 203 39 52 206 39 minecraft:sandstone
execute if score #zs room matches 3 run fill 40 215 0 40 215 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 215 0 59 215 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 215 0 58 215 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 215 1 58 215 19 minecraft:air
execute if score #zs room matches 3 run fill 40 215 20 40 215 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 215 20 59 215 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 215 39 58 215 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 215 20 58 215 38 minecraft:air
execute if score #zs room matches 3 run fill 41 201 1 41 204 2 minecraft:sandstone
execute if score #zs room matches 3 run fill 41 205 1 41 205 2 minecraft:red_sand
execute if score #zs room matches 3 run fill 50 201 1 58 204 9 minecraft:sandstone
execute if score #zs room matches 3 run fill 50 205 1 58 205 9 minecraft:red_sand
execute if score #zs room matches 3 run fill 41 201 8 41 204 38 minecraft:sandstone
execute if score #zs room matches 3 run fill 41 205 8 41 205 38 minecraft:red_sand
execute if score #zs room matches 3 run fill 49 201 8 49 204 38 minecraft:sandstone
execute if score #zs room matches 3 run fill 49 205 8 49 205 38 minecraft:red_sand
execute if score #zs room matches 3 run fill 42 201 9 42 204 38 minecraft:sandstone
execute if score #zs room matches 3 run fill 42 205 9 42 205 38 minecraft:red_sand
execute if score #zs room matches 3 run fill 48 201 9 48 204 38 minecraft:sandstone
execute if score #zs room matches 3 run fill 48 205 9 48 205 38 minecraft:red_sand
execute if score #zs room matches 3 run fill 43 201 10 47 204 38 minecraft:sandstone
execute if score #zs room matches 3 run fill 43 205 10 47 205 38 minecraft:red_sand
execute if score #zs room matches 3 run fill 50 201 10 57 204 11 minecraft:sandstone
execute if score #zs room matches 3 run fill 50 205 10 57 205 11 minecraft:red_sand
execute if score #zs room matches 3 run fill 50 201 12 53 204 12 minecraft:sandstone
execute if score #zs room matches 3 run fill 50 205 12 53 205 12 minecraft:red_sand
execute if score #zs room matches 3 run fill 56 201 12 57 204 24 minecraft:sandstone
execute if score #zs room matches 3 run fill 56 205 12 57 205 24 minecraft:red_sand
execute if score #zs room matches 3 run fill 50 201 13 52 204 26 minecraft:sandstone
execute if score #zs room matches 3 run fill 50 205 13 52 205 26 minecraft:red_sand
execute if score #zs room matches 3 run fill 55 201 14 55 204 25 minecraft:sandstone
execute if score #zs room matches 3 run fill 55 205 14 55 205 25 minecraft:red_sand
execute if score #zs room matches 3 run fill 53 201 15 54 204 26 minecraft:sandstone
execute if score #zs room matches 3 run fill 53 205 15 54 205 26 minecraft:red_sand
execute if score #zs room matches 3 run fill 58 201 15 58 204 24 minecraft:sandstone
execute if score #zs room matches 3 run fill 58 205 15 58 205 24 minecraft:red_sand
execute if score #zs room matches 3 run fill 50 201 27 51 204 38 minecraft:sandstone
execute if score #zs room matches 3 run fill 50 205 27 51 205 38 minecraft:red_sand
execute if score #zs room matches 3 run fill 52 201 29 52 204 38 minecraft:sandstone
execute if score #zs room matches 3 run fill 52 205 29 52 205 38 minecraft:red_sand
execute if score #zs room matches 3 run fill 53 201 32 53 204 38 minecraft:sandstone
execute if score #zs room matches 4 run fill 53 205 32 53 205 38 minecraft:red_sand
execute if score #zs room matches 5 run fill 54 201 34 54 204 38 minecraft:sandstone
execute if score #zs room matches 6 run fill 54 205 34 54 205 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 55 201 35 55 204 38 minecraft:sandstone
execute if score #zs room matches 6 run fill 55 205 35 55 205 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 56 201 36 58 204 38 minecraft:sandstone
execute if score #zs room matches 6 run fill 56 205 36 58 205 38 minecraft:red_sand
execute if score #zs room matches 6 run fill 42 201 1 42 205 2 minecraft:sandstone
execute if score #zs room matches 6 run fill 42 206 1 42 206 2 minecraft:red_sand
execute if score #zs room matches 6 run fill 49 201 1 49 205 7 minecraft:sandstone
execute if score #zs room matches 6 run fill 49 206 1 49 206 7 minecraft:red_sand
execute if score #zs room matches 6 run fill 41 201 3 41 205 7 minecraft:sandstone
execute if score #zs room matches 6 run fill 41 206 3 41 206 7 minecraft:red_sand
execute if score #zs room matches 6 run fill 42 201 8 42 205 8 minecraft:sandstone
execute if score #zs room matches 6 run fill 42 206 8 42 206 8 minecraft:red_sand
execute if score #zs room matches 6 run fill 48 201 8 48 205 8 minecraft:sandstone
execute if score #zs room matches 6 run fill 48 206 8 48 206 8 minecraft:red_sand
execute if score #zs room matches 6 run fill 43 201 9 44 205 9 minecraft:sandstone
execute if score #zs room matches 6 run fill 43 206 9 44 206 9 minecraft:red_sand
execute if score #zs room matches 6 run fill 47 201 9 47 205 9 minecraft:sandstone
execute if score #zs room matches 6 run fill 47 206 9 47 206 9 minecraft:red_sand
execute if score #zs room matches 6 run fill 56 201 25 58 205 25 minecraft:sandstone
execute if score #zs room matches 6 run fill 56 206 25 58 206 25 minecraft:red_sand
execute if score #zs room matches 6 run fill 55 201 26 56 205 34 minecraft:sandstone
execute if score #zs room matches 7 run fill 55 206 26 56 206 34 minecraft:red_sand
execute if score #zs room matches 7 run fill 54 201 27 54 205 33 minecraft:sandstone
execute if score #zs room matches 7 run fill 54 206 27 54 206 33 minecraft:red_sand
execute if score #zs room matches 7 run fill 53 201 29 53 205 31 minecraft:sandstone
execute if score #zs room matches 7 run fill 53 206 29 53 206 31 minecraft:red_sand
execute if score #zs room matches 7 run fill 57 201 30 58 205 35 minecraft:sandstone
execute if score #zs room matches 7 run fill 57 206 30 58 206 35 minecraft:red_sand
execute if score #zs room matches 7 run fill 56 201 35 56 205 35 minecraft:sandstone
execute if score #zs room matches 7 run fill 56 206 35 56 206 35 minecraft:red_sand
execute if score #zs room matches 7 run fill 43 201 1 48 206 2 minecraft:sandstone
execute if score #zs room matches 7 run fill 43 207 1 48 207 2 minecraft:red_sand
execute if score #zs room matches 7 run fill 42 201 3 43 206 3 minecraft:sandstone
execute if score #zs room matches 7 run fill 42 207 3 43 207 3 minecraft:red_sand
execute if score #zs room matches 7 run fill 47 201 3 48 206 3 minecraft:sandstone
execute if score #zs room matches 7 run fill 47 207 3 48 207 3 minecraft:red_sand
execute if score #zs room matches 7 run fill 42 201 4 42 206 7 minecraft:sandstone
execute if score #zs room matches 7 run fill 42 207 4 42 207 7 minecraft:red_sand
execute if score #zs room matches 7 run fill 48 201 4 48 206 7 minecraft:sandstone
execute if score #zs room matches 7 run fill 48 207 4 48 207 7 minecraft:red_sand
execute if score #zs room matches 7 run fill 43 201 7 43 206 8 minecraft:sandstone
execute if score #zs room matches 7 run fill 43 207 7 43 207 8 minecraft:red_sand
execute if score #zs room matches 7 run fill 47 201 7 47 206 8 minecraft:sandstone
execute if score #zs room matches 7 run fill 47 207 7 47 207 8 minecraft:red_sand
execute if score #zs room matches 7 run fill 44 201 8 44 206 8 minecraft:sandstone
execute if score #zs room matches 7 run fill 44 207 8 44 207 8 minecraft:red_sand
execute if score #zs room matches 7 run fill 44 201 3 46 207 7 minecraft:sandstone
execute if score #zs room matches 7 run fill 44 208 3 46 208 7 minecraft:red_sand
execute if score #zs room matches 7 run fill 43 201 4 43 207 6 minecraft:sandstone
execute if score #zs room matches 7 run fill 43 208 4 43 208 6 minecraft:red_sand
execute if score #zs room matches 7 run fill 47 201 4 47 207 6 minecraft:sandstone
execute if score #zs room matches 7 run fill 47 208 4 47 208 6 minecraft:red_sand
execute if score #zs room matches 7 run fill 57 201 26 58 211 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill 57 212 26 58 212 29 minecraft:red_sand
execute if score #zs room matches 7 run fill 45 201 8 46 212 9 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill 45 213 8 46 213 9 minecraft:red_sand
execute if score #zs room matches 7 run fill 58 201 10 58 212 14 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill 58 213 10 58 213 14 minecraft:red_sand
execute if score #zs room matches 7 run fill 53 201 13 53 212 14 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill 53 213 13 53 213 14 minecraft:red_sand
execute if score #zs room matches 7 run fill 54 201 14 54 212 14 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill 54 213 14 54 213 14 minecraft:red_sand
execute if score #zs room matches 7 run fill 52 201 27 53 212 28 minecraft:smooth_red_sandstone
execute if score #zs room matches 7 run fill 52 213 27 53 213 28 minecraft:red_sand
execute if score #zs room matches 7 run fill 54 201 12 55 212 13 minecraft:terracotta
execute if score #zs room matches 7 run fill 54 213 12 55 213 13 minecraft:red_sand
execute if score #zs room matches 7 positioned 45 206 38 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 7 positioned 41 206 14 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 7 positioned 57 206 6 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned 50 206 29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 46 206 19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 46 206 36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 46 206 38 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 42 208 4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 55 206 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 57 206 12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 50 206 30 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 51 206 24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 50 206 33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 45 206 20 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 49 206 32 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 43 207 9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 45 206 23 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 44 206 30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 run setblock 53 214 13 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 53 214 28 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 55 214 12 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 57 213 26 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 58 214 14 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 58 213 26 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 58 213 27 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 58 213 28 minecraft:dead_bush keep
execute if score #zs room matches 8 positioned 53 206 4 run function rlk:room/prop/sd_palm
return 8
