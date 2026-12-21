# 구역 건설 (first6_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 0 38 208 18 minecraft:air
execute if score #zs room matches 1 run fill 21 209 0 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 -20 58 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 -1 58 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 1 run fill 40 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 23 200 -9 24 200 -7 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 32 200 14 36 200 17 minecraft:sandstone
execute if score #zs room matches 1 run fill 39 200 -13 43 200 -12 minecraft:sand
execute if score #zs room matches 1 run fill 40 200 -10 43 200 -9 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 45 200 -11 47 200 -10 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 46 200 -9 49 200 -7 minecraft:sand
execute if score #zs room matches 1 run fill 20 204 -16 20 207 -13 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 201 -12 20 201 -12 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 203 -7 20 204 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 202 -16 20 205 -14 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 201 -14 20 201 -13 minecraft:terracotta
execute if score #zs room matches 1 run fill 20 202 -15 20 205 -13 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 28 204 -20 33 207 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill 22 201 -20 26 203 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 35 210 -20 35 210 -20 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 34 205 -20 39 206 -20 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 20 208 8 20 210 8 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 20 203 13 20 206 15 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 20 204 14 20 205 18 minecraft:terracotta
execute if score #zs room matches 1 run fill 20 204 12 20 206 15 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 39 206 1 39 209 5 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 39 210 13 39 210 16 minecraft:sandstone
execute if score #zs room matches 1 run fill 39 201 6 39 203 10 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 39 209 0 39 210 0 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 33 203 19 36 203 19 minecraft:sandstone
execute if score #zs room matches 1 run fill 24 208 19 28 210 19 minecraft:sandstone
execute if score #zs room matches 1 run fill 25 202 19 30 202 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 20 206 19 24 208 19 minecraft:sandstone
execute if score #zs room matches 1 run fill 36 203 19 39 204 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 27 205 19 27 207 19 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 59 204 -17 59 207 -17 minecraft:terracotta
execute if score #zs room matches 1 run fill 59 208 -16 59 210 -13 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 59 207 -11 59 209 -7 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 59 201 -7 59 203 -5 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 40 207 -20 40 208 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 49 207 -20 52 208 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 53 209 -20 58 210 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill 53 208 -20 54 210 -20 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 51 210 -1 56 210 -1 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 42 201 -1 46 202 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 42 209 -1 45 209 -1 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 1 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 0 38 210 18 minecraft:air
execute if score #zs room matches 1 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 1 run fill 53 201 -12 58 201 -12 minecraft:red_sand
execute if score #zs room matches 1 run fill 53 201 -11 54 201 -9 minecraft:red_sand
execute if score #zs room matches 1 run fill 55 201 -9 58 201 -9 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 -5 32 201 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 -4 25 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 -4 33 201 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 -2 31 201 0 minecraft:red_sand
execute if score #zs room matches 1 run fill 22 201 -1 25 201 0 minecraft:red_sand
execute if score #zs room matches 1 run fill 25 201 8 31 201 8 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 9 27 201 11 minecraft:red_sand
execute if score #zs room matches 1 run fill 31 201 9 31 201 14 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 12 30 201 12 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 13 30 201 13 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 17 26 201 17 minecraft:red_sand
execute if score #zs room matches 1 run fill 55 201 -11 58 201 -10 minecraft:sandstone
execute if score #zs room matches 1 run fill 55 202 -11 58 202 -10 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 9 30 201 9 minecraft:sandstone
execute if score #zs room matches 1 run fill 28 202 9 30 202 9 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 10 30 201 11 minecraft:sandstone
execute if score #zs room matches 1 run fill 30 202 10 30 202 11 minecraft:red_sand
execute if score #zs room matches 1 run fill 25 201 16 25 201 16 minecraft:sandstone
execute if score #zs room matches 1 run fill 25 202 16 25 202 16 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 16 24 201 16 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 24 202 16 24 202 16 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 16 26 201 16 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 26 202 16 26 202 16 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 12 23 202 15 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 21 203 12 23 203 15 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 14 26 202 15 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 24 203 14 26 203 15 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 12 26 202 13 minecraft:terracotta
execute if score #zs room matches 1 run fill 24 203 12 26 203 13 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 10 29 207 11 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 28 208 10 29 208 11 minecraft:red_sand
execute if score #zs room matches 1 run fill 39 186 -7 46 199 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill 33 186 -1 37 199 12 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 186 2 24 199 6 minecraft:sandstone
execute if score #zs room matches 1 run fill 26 186 2 31 199 6 minecraft:sandstone
execute if score #zs room matches 1 run fill 36 186 2 39 199 6 minecraft:sandstone
execute if score #zs room matches 1 run fill 33 186 14 37 199 19 minecraft:sandstone
execute if score #zs room matches 1 run fill 40 186 -6 45 186 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill 40 187 -6 45 188 -2 minecraft:sand
execute if score #zs room matches 1 run fill 40 189 -6 45 201 -2 minecraft:air
execute if score #zs room matches 1 run fill 34 186 0 36 186 11 minecraft:sandstone
execute if score #zs room matches 1 run fill 34 187 0 36 188 11 minecraft:sand
execute if score #zs room matches 1 run fill 34 189 0 36 201 11 minecraft:air
execute if score #zs room matches 1 run fill 21 186 3 23 186 5 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 187 3 23 188 5 minecraft:sand
execute if score #zs room matches 1 run fill 21 189 3 23 201 5 minecraft:air
execute if score #zs room matches 1 run fill 27 186 3 30 186 5 minecraft:sandstone
execute if score #zs room matches 1 run fill 27 187 3 30 188 5 minecraft:sand
execute if score #zs room matches 1 run fill 27 189 3 30 201 5 minecraft:air
execute if score #zs room matches 1 run fill 37 186 3 38 186 5 minecraft:sandstone
execute if score #zs room matches 1 run fill 37 187 3 38 188 5 minecraft:sand
execute if score #zs room matches 1 run fill 37 189 3 38 201 5 minecraft:air
execute if score #zs room matches 1 run fill 34 186 15 36 186 18 minecraft:sandstone
execute if score #zs room matches 1 run fill 34 187 15 36 188 18 minecraft:sand
execute if score #zs room matches 2 run fill 34 189 15 36 201 18 minecraft:air
execute if score #zs room matches 3 positioned 47 201 -13 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 4 positioned 37 201 -3 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned 27 201 6 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 6 positioned 32 201 7 run function rlk:room/prop/sd_rock
execute if score #zs room matches 7 positioned 39 201 -10 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 8 positioned 36 201 -7 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned 39 201 -6 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned 55 201 -5 run function rlk:room/prop/sd_palm
execute if score #zs room matches 9 positioned 53 201 -6 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned 25 201 1 run function rlk:room/prop/sd_rock
execute if score #zs room matches 9 positioned 30 202 -1 run function rlk:room/prop/sd_rock
execute if score #zs room matches 9 positioned 47 201 -9 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 9 positioned 26 201 -16 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 54 201 -8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 29 201 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 25 201 -12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 22 204 12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 48 201 -5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 46 201 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 47 201 -14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 23 201 -13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 25 201 -7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 54 201 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 37 201 -19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 55 201 -13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 44 201 -16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 50 201 -3 run function rlk:room/prop/sd_dry
return 10
