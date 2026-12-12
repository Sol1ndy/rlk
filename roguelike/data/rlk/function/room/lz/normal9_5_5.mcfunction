# 구역 건설 (normal9_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 21 18 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 40 19 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 40 0 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 59 19 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 40 19 208 58 minecraft:air
execute if score #zs room matches 1 run fill 1 209 40 19 209 58 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 20 200 40 39 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill 39 201 40 39 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 20 201 40 38 209 40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 20 201 59 38 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 20 201 41 38 208 58 minecraft:air
execute if score #zs room matches 1 run fill 20 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 7 200 54 9 200 56 minecraft:sand
execute if score #zs room matches 1 run fill 20 200 47 21 200 48 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 14 200 38 18 200 40 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 13 200 31 14 200 32 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 8 200 29 12 200 32 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 0 201 22 0 201 22 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 0 204 20 0 207 20 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 19 201 22 19 201 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 19 210 23 19 210 28 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 19 206 26 19 208 28 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 12 204 20 17 205 20 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 0 204 20 1 207 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 17 207 20 17 208 20 minecraft:sandstone
execute if score #zs room matches 1 run fill 14 201 20 16 202 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 0 205 43 0 208 48 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 0 208 49 0 210 54 minecraft:terracotta
execute if score #zs room matches 1 run fill 0 206 45 0 206 45 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 203 59 2 205 59 minecraft:terracotta
execute if score #zs room matches 1 run fill 14 201 59 16 202 59 minecraft:sandstone
execute if score #zs room matches 1 run fill 39 209 54 39 210 57 minecraft:terracotta
execute if score #zs room matches 1 run fill 39 201 55 39 203 57 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 39 209 54 39 210 54 minecraft:sandstone
execute if score #zs room matches 1 run fill 25 201 40 30 201 40 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 23 205 40 24 206 40 minecraft:terracotta
execute if score #zs room matches 1 run fill 36 203 40 38 204 40 minecraft:terracotta
execute if score #zs room matches 1 run fill 26 205 40 28 207 40 minecraft:terracotta
execute if score #zs room matches 1 run fill 20 205 59 25 207 59 minecraft:terracotta
execute if score #zs room matches 1 run fill 32 203 59 36 203 59 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 23 201 59 24 201 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 21 18 210 39 minecraft:air
execute if score #zs room matches 1 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 59 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 40 19 210 58 minecraft:air
execute if score #zs room matches 1 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 20 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 20 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 20 210 41 38 210 58 minecraft:air
execute if score #zs room matches 1 run fill 6 201 21 6 201 23 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 23 4 201 23 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 24 5 201 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 41 13 201 41 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 42 8 201 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 14 201 42 14 201 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 45 13 201 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 25 201 46 27 201 46 minecraft:red_sand
execute if score #zs room matches 1 run fill 29 201 47 31 201 47 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 48 31 201 57 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 49 22 201 49 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 201 50 20 201 50 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 201 51 19 201 51 minecraft:red_sand
execute if score #zs room matches 1 run fill 18 201 52 18 201 56 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 52 29 201 56 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 55 35 201 55 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 56 34 201 56 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 201 57 19 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 57 27 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 29 201 57 29 201 57 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 57 33 201 57 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 58 20 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 58 26 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 21 5 201 22 minecraft:sandstone
execute if score #zs room matches 1 run fill 4 202 21 5 202 22 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 22 3 201 22 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 202 22 3 202 22 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 23 5 201 23 minecraft:sandstone
execute if score #zs room matches 1 run fill 5 202 23 5 202 23 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 42 13 201 42 minecraft:sandstone
execute if score #zs room matches 1 run fill 9 202 42 13 202 42 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 43 9 201 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 9 202 43 9 202 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 44 11 201 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 10 202 44 11 202 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 47 26 201 47 minecraft:sandstone
execute if score #zs room matches 1 run fill 26 202 47 26 202 47 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 50 22 201 51 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 202 50 22 202 51 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 51 20 201 57 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 202 51 20 202 57 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 201 52 19 201 56 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 202 52 19 202 56 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 52 27 201 56 minecraft:sandstone
execute if score #zs room matches 1 run fill 26 202 52 27 202 56 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 57 26 201 57 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 202 57 26 202 57 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 58 25 201 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 202 58 25 202 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 25 201 47 25 201 47 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 25 202 47 25 202 47 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 47 27 201 47 minecraft:terracotta
execute if score #zs room matches 1 run fill 27 202 47 27 202 47 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 21 3 202 21 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 203 21 3 203 21 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 43 11 202 43 minecraft:sandstone
execute if score #zs room matches 1 run fill 10 203 43 11 203 43 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 52 25 202 56 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 203 52 25 203 56 minecraft:red_sand
execute if score #zs room matches 1 run fill 23 201 48 29 202 49 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 23 203 48 29 203 49 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 50 29 202 51 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 24 203 50 29 203 51 minecraft:red_sand
execute if score #zs room matches 1 run fill 23 201 50 23 202 51 minecraft:terracotta
execute if score #zs room matches 1 run fill 23 203 50 23 203 51 minecraft:red_sand
execute if score #zs room matches 1 run fill 18 201 31 18 205 31 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 18 206 31 18 206 31 minecraft:red_sand
execute if score #zs room matches 1 run fill 18 201 34 18 205 35 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 18 206 34 18 206 35 minecraft:red_sand
execute if score #zs room matches 1 run fill 18 201 32 18 205 33 minecraft:terracotta
execute if score #zs room matches 1 run fill 18 206 32 18 206 33 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 43 13 207 44 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 12 208 43 13 208 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 15 201 58 17 207 58 minecraft:terracotta
execute if score #zs room matches 1 run fill 15 208 58 17 208 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 186 20 19 199 26 minecraft:sandstone
execute if score #zs room matches 1 run fill 8 186 27 13 199 32 minecraft:sandstone
execute if score #zs room matches 1 run fill 11 186 21 18 186 25 minecraft:sandstone
execute if score #zs room matches 1 run fill 11 187 21 18 188 25 minecraft:sand
execute if score #zs room matches 1 run fill 11 189 21 18 201 25 minecraft:air
execute if score #zs room matches 1 run fill 9 186 28 12 186 31 minecraft:sandstone
execute if score #zs room matches 1 run fill 9 187 28 12 188 31 minecraft:sand
execute if score #zs room matches 2 run fill 9 189 28 12 201 31 minecraft:air
execute if score #zs room matches 3 positioned 26 203 52 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 4 positioned 34 201 49 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned 15 201 46 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 6 positioned 10 201 25 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned 32 201 52 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned 7 201 36 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 7 positioned 4 201 51 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned 37 201 48 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned 30 202 47 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned 7 201 42 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned 3 201 37 run function rlk:room/prop/sd_rock
execute if score #zs room matches 7 positioned 13 201 35 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 7 positioned 29 202 55 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned 18 201 44 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 2 201 37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 16 201 39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 37 201 41 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 17 201 43 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 37 201 57 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 11 201 30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 1 201 51 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 9 201 47 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 24 201 42 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 3 201 48 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 31 202 49 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 10 201 55 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 2 201 58 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 9 203 44 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 34 201 46 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 6 202 23 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 35 201 52 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 3 201 46 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 21 201 44 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 29 201 42 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 28 201 57 run function rlk:room/prop/sd_dry
return 8
