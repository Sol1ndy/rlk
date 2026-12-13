# 구역 건설 (boss4_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:red_sand
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 19 39 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 0 39 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 39 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:red_sand
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 40 201 -19 58 208 -1 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -19 58 209 -1 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 0 59 200 19 minecraft:red_sand
execute if score #zs room matches 4 run fill 59 201 0 59 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 40 201 19 58 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 40 201 0 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 40 209 0 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 31 200 -2 34 200 -1 minecraft:sandstone
execute if score #zs room matches 5 run fill 50 200 6 53 200 9 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 40 200 6 42 200 9 minecraft:sand
execute if score #zs room matches 5 run fill 49 200 -11 50 200 -9 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 42 200 3 45 200 6 minecraft:sandstone
execute if score #zs room matches 5 run fill 27 200 -7 28 200 -6 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 29 200 -17 30 200 -15 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 33 200 -10 37 200 -8 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 32 200 -13 33 200 -10 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 48 200 -5 52 200 -3 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 31 200 -18 32 200 -16 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 49 200 16 50 200 17 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 55 200 -6 56 200 -4 minecraft:sand
execute if score #zs room matches 5 run fill 36 200 12 38 200 14 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 20 203 -8 20 204 -6 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 20 202 -15 20 203 -11 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 20 208 -19 20 210 -15 minecraft:sandstone
execute if score #zs room matches 5 run fill 20 208 -14 20 209 -10 minecraft:sandstone
execute if score #zs room matches 5 run fill 20 208 -7 20 210 -2 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 31 202 -20 31 202 -20 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 24 206 -20 28 208 -20 minecraft:sandstone
execute if score #zs room matches 5 run fill 39 201 -20 39 203 -20 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 35 209 -20 37 210 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 22 209 -20 25 210 -20 minecraft:sandstone
execute if score #zs room matches 5 run fill 24 203 -20 28 203 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 20 204 11 20 204 13 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 20 204 17 20 205 18 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 20 202 18 20 204 18 minecraft:terracotta
execute if score #zs room matches 5 run fill 20 207 16 20 209 18 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 20 202 17 20 202 19 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 20 204 2 20 204 7 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 26 206 19 26 209 19 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 28 201 19 28 204 19 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 36 210 19 38 210 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 36 208 19 39 210 19 minecraft:sandstone
execute if score #zs room matches 5 run fill 26 202 19 29 205 19 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 28 206 19 31 208 19 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 59 205 -5 59 206 -1 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 59 209 -6 59 210 -6 minecraft:sandstone
execute if score #zs room matches 5 run fill 59 205 -20 59 208 -18 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 57 210 -20 57 210 -20 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 46 202 -20 46 205 -20 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 46 207 -20 47 209 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 46 201 -20 46 203 -20 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 40 203 -20 44 206 -20 minecraft:sandstone
execute if score #zs room matches 5 run fill 59 202 8 59 203 8 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 59 209 0 59 210 3 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 59 205 2 59 207 7 minecraft:sandstone
execute if score #zs room matches 5 run fill 59 209 9 59 210 14 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 46 206 19 50 209 19 minecraft:sandstone
execute if score #zs room matches 5 run fill 52 208 19 56 210 19 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 45 206 19 49 207 19 minecraft:sandstone
execute if score #zs room matches 5 run fill 48 201 19 50 204 19 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 19 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 18 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -19 58 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 18 minecraft:air
execute if score #zs room matches 5 positioned 46 201 7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 31 201 -15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 37 201 -13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 26 201 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 39 201 -2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 45 201 -10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 28 201 -2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 51 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 49 201 -15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 21 201 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 33 201 -11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 39 201 -10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 45 201 11 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 47 201 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 29 201 16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 33 201 11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 46 201 -11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 37 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 26 201 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 33 201 11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 24 201 -14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 46 201 13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 21 201 12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 23 201 13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 30 201 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 39 201 -1 run function rlk:room/prop/sd_bush
return 6
