# 구역 건설 (normal17_6, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 1 18 208 19 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 20 18 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 20 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 40 19 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 40 0 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 40 19 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 59 18 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 40 18 208 58 minecraft:air
execute if score #zs room matches 1 run fill 1 209 40 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 12 200 6 14 200 8 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 15 200 50 16 200 52 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 8 200 1 9 200 3 minecraft:sand
execute if score #zs room matches 1 run fill 1 200 47 2 200 48 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 10 200 49 14 200 52 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 9 200 28 11 200 30 minecraft:sand
execute if score #zs room matches 1 run fill 0 207 8 0 208 9 minecraft:terracotta
execute if score #zs room matches 1 run fill 0 206 7 0 207 12 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 0 201 8 0 204 11 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 206 2 0 208 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 19 202 3 19 203 5 minecraft:terracotta
execute if score #zs room matches 1 run fill 19 205 9 19 208 10 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 203 15 19 206 17 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 19 208 1 19 210 5 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 19 206 13 19 206 13 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 19 209 9 19 210 13 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 5 203 0 6 203 0 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 10 202 0 14 203 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 5 205 0 6 206 0 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 8 210 0 8 210 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 0 207 20 0 210 24 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 0 202 26 0 202 29 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 206 26 0 209 30 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 209 25 19 210 26 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 19 201 22 19 202 25 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 205 24 19 207 29 minecraft:terracotta
execute if score #zs room matches 1 run fill 0 206 56 0 207 57 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 0 205 47 0 206 50 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 209 40 0 210 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 204 41 19 206 46 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 19 209 43 19 210 46 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 19 205 44 19 208 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 205 51 19 208 52 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 0 209 59 5 210 59 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 3 201 59 6 204 59 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 15 208 59 16 208 59 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 12 206 59 13 206 59 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 1 18 210 19 minecraft:air
execute if score #zs room matches 1 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 20 18 210 39 minecraft:air
execute if score #zs room matches 1 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 40 18 210 58 minecraft:air
execute if score #zs room matches 1 run fill 6 201 10 9 201 11 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 12 6 201 15 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 12 9 201 21 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 16 5 201 16 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 22 11 201 22 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 23 10 201 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 24 1 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 24 9 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 25 3 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 25 8 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 26 5 201 26 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 34 5 201 36 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 35 12 201 35 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 36 4 201 37 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 36 13 201 37 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 37 1 201 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 37 10 201 37 minecraft:red_sand
execute if score #zs room matches 1 run fill 14 201 37 14 201 37 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 38 3 201 42 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 38 9 201 46 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 43 2 201 46 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 44 5 201 47 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 45 4 201 46 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 45 8 201 47 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 47 4 201 47 minecraft:red_sand
execute if score #zs room matches 1 run fill 7 201 12 8 201 17 minecraft:sandstone
execute if score #zs room matches 1 run fill 7 202 12 8 202 17 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 16 6 201 16 minecraft:sandstone
execute if score #zs room matches 1 run fill 6 202 16 6 202 16 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 17 5 201 17 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 202 17 5 202 17 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 18 2 201 18 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 202 18 2 202 18 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 18 8 201 24 minecraft:sandstone
execute if score #zs room matches 1 run fill 8 202 18 8 202 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 19 1 201 23 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 202 19 1 202 23 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 22 2 201 24 minecraft:sandstone
execute if score #zs room matches 1 run fill 2 202 22 2 202 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 22 9 201 23 minecraft:sandstone
execute if score #zs room matches 1 run fill 9 202 22 9 202 23 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 23 3 201 24 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 202 23 3 202 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 7 201 23 7 201 24 minecraft:sandstone
execute if score #zs room matches 1 run fill 7 202 23 7 202 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 24 6 201 24 minecraft:sandstone
execute if score #zs room matches 1 run fill 4 202 24 6 202 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 25 5 201 25 minecraft:sandstone
execute if score #zs room matches 1 run fill 4 202 25 5 202 25 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 36 10 201 36 minecraft:sandstone
execute if score #zs room matches 1 run fill 6 202 36 10 202 36 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 37 9 201 37 minecraft:sandstone
execute if score #zs room matches 1 run fill 5 202 37 9 202 37 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 38 8 201 42 minecraft:sandstone
execute if score #zs room matches 1 run fill 4 202 38 8 202 42 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 43 8 201 43 minecraft:sandstone
execute if score #zs room matches 1 run fill 5 202 43 8 202 43 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 44 8 201 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 6 202 44 8 202 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 17 6 202 23 minecraft:sandstone
execute if score #zs room matches 1 run fill 6 203 17 6 203 23 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 18 5 202 22 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 203 18 5 203 22 minecraft:red_sand
execute if score #zs room matches 1 run fill 7 201 18 7 202 22 minecraft:sandstone
execute if score #zs room matches 1 run fill 7 203 18 7 203 22 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 19 2 202 21 minecraft:sandstone
execute if score #zs room matches 1 run fill 2 203 19 2 203 21 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 23 5 202 23 minecraft:sandstone
execute if score #zs room matches 1 run fill 4 203 23 5 203 23 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 23 11 205 24 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 11 206 23 11 206 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 23 12 205 24 minecraft:terracotta
execute if score #zs room matches 1 run fill 12 206 23 12 206 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 18 201 28 18 206 31 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 18 207 28 18 207 31 minecraft:red_sand
execute if score #zs room matches 1 run fill 18 201 27 18 206 27 minecraft:terracotta
execute if score #zs room matches 1 run fill 18 207 27 18 207 27 minecraft:red_sand
execute if score #zs room matches 1 run fill 18 201 32 18 206 32 minecraft:terracotta
execute if score #zs room matches 1 run fill 18 207 32 18 207 32 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 49 5 207 49 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 4 208 49 5 208 49 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 34 4 207 35 minecraft:terracotta
execute if score #zs room matches 1 run fill 3 208 34 4 208 35 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 43 4 207 44 minecraft:terracotta
execute if score #zs room matches 1 run fill 3 208 43 4 208 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 50 5 207 50 minecraft:terracotta
execute if score #zs room matches 1 run fill 4 208 50 5 208 50 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 186 0 17 199 12 minecraft:sandstone
execute if score #zs room matches 1 run fill 11 186 14 17 199 20 minecraft:sandstone
execute if score #zs room matches 1 run fill 11 186 39 15 199 50 minecraft:sandstone
execute if score #zs room matches 1 run fill 11 186 52 15 199 59 minecraft:sandstone
execute if score #zs room matches 1 run fill 12 186 1 16 186 11 minecraft:sandstone
execute if score #zs room matches 1 run fill 12 187 1 16 188 11 minecraft:sand
execute if score #zs room matches 1 run fill 12 189 1 16 201 11 minecraft:air
execute if score #zs room matches 1 run fill 12 186 15 16 186 19 minecraft:sandstone
execute if score #zs room matches 1 run fill 12 187 15 16 188 19 minecraft:sand
execute if score #zs room matches 1 run fill 12 189 15 16 201 19 minecraft:air
execute if score #zs room matches 1 run fill 12 186 40 14 186 49 minecraft:sandstone
execute if score #zs room matches 1 run fill 12 187 40 14 188 49 minecraft:sand
execute if score #zs room matches 1 run fill 12 189 40 14 201 49 minecraft:air
execute if score #zs room matches 1 run fill 12 186 53 14 186 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 12 187 53 14 188 58 minecraft:sand
execute if score #zs room matches 2 run fill 12 189 53 14 201 58 minecraft:air
execute if score #zs room matches 3 positioned 15 201 54 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 4 positioned 5 203 39 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 7 202 25 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 6 positioned 8 201 7 run function rlk:room/prop/sd_pots
execute if score #zs room matches 7 positioned 6 202 46 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned 6 204 22 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned 9 202 10 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned 6 201 56 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 9 positioned 5 202 16 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned 1 201 58 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned 15 201 37 run function rlk:room/prop/sd_rock
execute if score #zs room matches 9 positioned 3 202 26 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned 3 204 18 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 9 positioned 7 203 42 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 15 201 11 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 17 201 27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 9 201 51 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 8 203 19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 16 201 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 13 201 51 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 11 201 43 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 17 201 33 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 1 201 12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 5 201 9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 18 201 16 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 3 202 38 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 13 201 27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 13 201 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 14 201 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 1 201 36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 9 201 31 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 8 201 31 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 15 201 29 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 run setblock 3 209 34 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 3 209 43 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 4 209 49 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 5 209 49 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 12 207 24 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 18 208 30 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 18 208 31 minecraft:dead_bush keep
return 10
