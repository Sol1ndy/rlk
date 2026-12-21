# 구역 건설 (levelup0_7, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 21 18 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 40 19 200 59 minecraft:red_sand
execute if score #zs room matches 2 run fill 0 201 40 0 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 59 19 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 40 19 208 58 minecraft:air
execute if score #zs room matches 3 run fill 1 209 40 19 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 40 39 200 59 minecraft:red_sand
execute if score #zs room matches 3 run fill 39 201 40 39 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 20 201 40 38 209 40 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 20 201 59 38 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 20 201 41 38 208 58 minecraft:air
execute if score #zs room matches 4 run fill 20 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 1 200 41 3 200 43 minecraft:sand
execute if score #zs room matches 4 run fill 9 200 48 10 200 51 minecraft:sand
execute if score #zs room matches 4 run fill 7 200 44 8 200 45 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 7 200 52 8 200 55 minecraft:sand
execute if score #zs room matches 4 run fill 24 200 49 28 200 51 minecraft:sand
execute if score #zs room matches 4 run fill 0 202 34 0 204 38 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 0 204 25 0 207 28 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 0 201 34 0 202 39 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 0 207 34 0 207 35 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 0 201 32 0 203 34 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 19 202 28 19 205 31 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 19 205 20 19 208 21 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 19 205 32 19 208 36 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 19 206 29 19 208 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 12 204 20 15 207 20 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 2 201 20 2 203 20 minecraft:sandstone
execute if score #zs room matches 4 run fill 0 201 40 0 202 45 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 0 209 45 0 210 47 minecraft:sandstone
execute if score #zs room matches 4 run fill 5 208 59 10 208 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 8 207 59 13 209 59 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 39 203 56 39 206 59 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 39 210 50 39 210 51 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 39 206 41 39 208 45 minecraft:sandstone
execute if score #zs room matches 4 run fill 21 210 40 25 210 40 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill 26 209 40 26 210 40 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 37 202 59 39 203 59 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 21 18 210 39 minecraft:air
execute if score #zs room matches 4 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 59 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 40 19 210 58 minecraft:air
execute if score #zs room matches 5 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 41 38 210 58 minecraft:air
execute if score #zs room matches 5 run fill 13 201 21 14 201 23 minecraft:red_sand
execute if score #zs room matches 5 run fill 15 201 23 18 201 23 minecraft:red_sand
execute if score #zs room matches 5 run fill 8 201 36 12 201 36 minecraft:red_sand
execute if score #zs room matches 5 run fill 8 201 37 8 201 38 minecraft:red_sand
execute if score #zs room matches 5 run fill 12 201 37 13 201 37 minecraft:red_sand
execute if score #zs room matches 5 run fill 13 201 38 13 201 41 minecraft:red_sand
execute if score #zs room matches 5 run fill 7 201 39 7 201 41 minecraft:red_sand
execute if score #zs room matches 5 run fill 14 201 40 18 201 45 minecraft:red_sand
execute if score #zs room matches 5 run fill 8 201 41 8 201 41 minecraft:red_sand
execute if score #zs room matches 5 run fill 12 201 41 12 201 41 minecraft:red_sand
execute if score #zs room matches 5 run fill 19 201 41 19 201 47 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 41 34 201 41 minecraft:red_sand
execute if score #zs room matches 5 run fill 9 201 42 11 201 42 minecraft:red_sand
execute if score #zs room matches 5 run fill 20 201 42 20 201 46 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 42 34 201 42 minecraft:red_sand
execute if score #zs room matches 5 run fill 26 201 43 26 201 47 minecraft:red_sand
execute if score #zs room matches 5 run fill 34 201 43 34 201 47 minecraft:red_sand
execute if score #zs room matches 5 run fill 12 201 44 13 201 45 minecraft:red_sand
execute if score #zs room matches 5 run fill 25 201 44 25 201 44 minecraft:red_sand
execute if score #zs room matches 5 run fill 35 201 44 35 201 44 minecraft:red_sand
execute if score #zs room matches 5 run fill 15 201 46 18 201 46 minecraft:red_sand
execute if score #zs room matches 5 run fill 27 201 46 27 201 48 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 46 33 201 48 minecraft:red_sand
execute if score #zs room matches 5 run fill 18 201 47 18 201 48 minecraft:red_sand
execute if score #zs room matches 5 run fill 28 201 47 28 201 48 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 47 32 201 47 minecraft:red_sand
execute if score #zs room matches 5 run fill 29 201 48 29 201 48 minecraft:red_sand
execute if score #zs room matches 5 run fill 30 201 49 30 201 49 minecraft:red_sand
execute if score #zs room matches 5 run fill 1 201 50 2 201 51 minecraft:red_sand
execute if score #zs room matches 5 run fill 2 201 52 2 201 53 minecraft:red_sand
execute if score #zs room matches 5 run fill 3 201 54 5 201 54 minecraft:red_sand
execute if score #zs room matches 5 run fill 5 201 55 6 201 58 minecraft:red_sand
execute if score #zs room matches 5 run fill 4 201 58 4 201 58 minecraft:red_sand
execute if score #zs room matches 5 run fill 15 201 21 18 201 22 minecraft:sandstone
execute if score #zs room matches 5 run fill 15 202 21 18 202 22 minecraft:red_sand
execute if score #zs room matches 5 run fill 9 201 37 11 201 41 minecraft:sandstone
execute if score #zs room matches 5 run fill 9 202 37 11 202 41 minecraft:red_sand
execute if score #zs room matches 5 run fill 12 201 38 12 201 40 minecraft:sandstone
execute if score #zs room matches 5 run fill 12 202 38 12 202 40 minecraft:red_sand
execute if score #zs room matches 5 run fill 8 201 39 8 201 40 minecraft:sandstone
execute if score #zs room matches 5 run fill 8 202 39 8 202 40 minecraft:red_sand
execute if score #zs room matches 5 run fill 29 201 41 31 201 46 minecraft:sandstone
execute if score #zs room matches 5 run fill 29 202 41 31 202 46 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 42 32 201 46 minecraft:sandstone
execute if score #zs room matches 5 run fill 32 202 42 32 202 46 minecraft:red_sand
execute if score #zs room matches 5 run fill 27 201 43 28 201 45 minecraft:sandstone
execute if score #zs room matches 5 run fill 27 202 43 28 202 45 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 43 33 201 45 minecraft:sandstone
execute if score #zs room matches 5 run fill 33 202 43 33 202 45 minecraft:red_sand
execute if score #zs room matches 5 run fill 28 201 46 28 201 46 minecraft:sandstone
execute if score #zs room matches 5 run fill 28 202 46 28 202 46 minecraft:red_sand
execute if score #zs room matches 5 run fill 29 201 47 30 201 47 minecraft:sandstone
execute if score #zs room matches 5 run fill 29 202 47 30 202 47 minecraft:red_sand
execute if score #zs room matches 5 run fill 1 201 52 1 201 58 minecraft:sandstone
execute if score #zs room matches 5 run fill 1 202 52 1 202 58 minecraft:red_sand
execute if score #zs room matches 5 run fill 2 201 54 2 201 58 minecraft:sandstone
execute if score #zs room matches 5 run fill 2 202 54 2 202 58 minecraft:red_sand
execute if score #zs room matches 5 run fill 3 201 55 4 201 57 minecraft:sandstone
execute if score #zs room matches 5 run fill 3 202 55 4 202 57 minecraft:red_sand
execute if score #zs room matches 5 run fill 3 201 58 3 201 58 minecraft:sandstone
execute if score #zs room matches 5 run fill 3 202 58 3 202 58 minecraft:red_sand
execute if score #zs room matches 5 run fill 5 201 23 5 205 25 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 5 206 23 5 206 25 minecraft:red_sand
execute if score #zs room matches 5 run fill 4 201 24 4 205 24 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 4 206 24 4 206 24 minecraft:red_sand
execute if score #zs room matches 5 run fill 6 201 24 6 205 24 minecraft:terracotta
execute if score #zs room matches 5 run fill 6 206 24 6 206 24 minecraft:red_sand
execute if score #zs room matches 5 run fill 1 201 21 1 206 21 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 1 207 21 1 207 21 minecraft:red_sand
execute if score #zs room matches 5 run fill 1 201 26 1 206 26 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 1 207 26 1 207 26 minecraft:red_sand
execute if score #zs room matches 5 run fill 7 201 42 8 206 43 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 7 207 42 8 207 43 minecraft:red_sand
execute if score #zs room matches 5 run fill 1 201 22 1 206 25 minecraft:terracotta
execute if score #zs room matches 5 run fill 1 207 22 1 207 25 minecraft:red_sand
execute if score #zs room matches 5 run fill 25 201 41 28 207 41 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 25 208 41 28 208 41 minecraft:red_sand
execute if score #zs room matches 5 run fill 12 201 42 13 207 43 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 12 208 42 13 208 43 minecraft:red_sand
execute if score #zs room matches 5 run fill 27 201 42 28 207 42 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 27 208 42 28 208 42 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 47 31 207 47 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 31 208 47 31 208 47 minecraft:red_sand
execute if score #zs room matches 5 run fill 25 201 42 26 207 42 minecraft:terracotta
execute if score #zs room matches 5 run fill 25 208 42 26 208 42 minecraft:red_sand
execute if score #zs room matches 5 run fill 30 201 48 32 207 48 minecraft:terracotta
execute if score #zs room matches 5 run fill 30 208 48 32 208 48 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 49 31 207 49 minecraft:terracotta
execute if score #zs room matches 5 run fill 31 208 49 31 208 49 minecraft:red_sand
execute if score #zs room matches 5 positioned 26 201 49 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 5 positioned 3 201 33 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned 29 203 44 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 12 201 27 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned 8 201 34 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 5 positioned 34 201 55 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 5 positioned 5 201 50 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 17 201 25 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 5 201 41 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 8 201 54 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 8 201 52 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 30 201 50 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 31 201 54 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 24 201 42 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 13 201 36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 9 201 32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 16 201 47 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 10 201 48 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 27 202 47 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 30 203 44 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 37 201 49 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 6 201 30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 4 201 28 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 2 201 39 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 11 201 54 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 run setblock 1 208 21 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 1 208 25 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 1 208 26 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 5 207 23 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 5 207 24 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 5 207 25 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 6 207 24 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 12 209 43 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 13 209 42 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 25 209 41 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 27 209 42 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 28 209 42 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 30 209 48 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 31 209 47 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 31 209 49 minecraft:dead_bush keep
return 6
