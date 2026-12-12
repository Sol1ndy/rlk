# 구역 건설 (normal6_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 19 minecraft:air
execute if score #zs room matches 1 run fill -19 209 1 -1 209 19 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 39 -1 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 20 -1 208 38 minecraft:air
execute if score #zs room matches 1 run fill -19 209 20 -1 209 38 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 0 201 0 18 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 0 201 1 18 208 19 minecraft:air
execute if score #zs room matches 1 run fill 0 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 0 201 39 18 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 0 201 20 18 208 38 minecraft:air
execute if score #zs room matches 1 run fill 0 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -14 200 2 -11 200 5 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 7 200 16 10 200 17 minecraft:sand
execute if score #zs room matches 1 run fill -15 200 33 -13 200 36 minecraft:sandstone
execute if score #zs room matches 1 run fill -3 200 20 1 200 22 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -15 200 4 -12 200 7 minecraft:sandstone
execute if score #zs room matches 1 run fill 12 200 11 14 200 13 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 11 200 12 15 200 15 minecraft:sand
execute if score #zs room matches 1 run fill -20 210 2 -20 210 5 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -20 205 8 -20 208 10 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -20 208 11 -20 209 11 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -20 201 8 -20 204 9 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -20 207 17 -20 208 17 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -5 205 0 -5 208 0 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -16 209 0 -15 210 0 minecraft:terracotta
execute if score #zs room matches 1 run fill -5 203 0 -5 204 0 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 205 0 -5 206 0 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -15 202 0 -13 202 0 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -20 205 28 -20 205 31 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -20 207 28 -20 208 31 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -20 208 33 -20 210 38 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -20 209 25 -20 210 26 minecraft:sandstone
execute if score #zs room matches 1 run fill -13 201 39 -9 203 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -8 207 39 -8 207 39 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -16 208 39 -16 210 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -6 205 39 -6 207 39 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -6 206 39 -2 206 39 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -6 206 39 -2 208 39 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 19 206 14 19 209 15 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 19 208 9 19 209 13 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 19 201 14 19 203 18 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 204 6 19 204 8 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 16 202 0 19 203 0 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 0 201 0 1 202 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 12 207 0 16 208 0 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 19 206 33 19 209 33 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 210 28 19 210 31 minecraft:terracotta
execute if score #zs room matches 1 run fill 19 207 30 19 210 33 minecraft:terracotta
execute if score #zs room matches 1 run fill 19 205 32 19 206 32 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 205 23 19 205 23 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 19 207 21 19 210 26 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 4 208 39 4 210 39 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 16 201 39 17 201 39 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 0 207 39 1 210 39 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 1 -1 210 19 minecraft:air
execute if score #zs room matches 1 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 39 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 20 -1 210 38 minecraft:air
execute if score #zs room matches 1 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 0 210 1 18 210 19 minecraft:air
execute if score #zs room matches 1 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 0 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 0 210 20 18 210 38 minecraft:air
execute if score #zs room matches 1 run fill 0 201 9 3 201 9 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 10 0 201 13 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 10 4 201 10 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 11 4 201 14 minecraft:red_sand
execute if score #zs room matches 1 run fill -6 201 14 -1 201 14 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 14 3 201 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -6 201 15 -6 201 21 minecraft:red_sand
execute if score #zs room matches 1 run fill -4 201 15 2 201 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -5 201 16 -5 201 24 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 22 -7 201 22 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 23 -12 201 27 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 24 6 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 25 -11 201 28 minecraft:red_sand
execute if score #zs room matches 1 run fill -4 201 25 -1 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 25 5 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill 7 201 25 8 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 26 -10 201 29 minecraft:red_sand
execute if score #zs room matches 1 run fill -4 201 26 -2 201 27 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 26 4 201 26 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 26 8 201 31 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 27 -9 201 27 minecraft:red_sand
execute if score #zs room matches 1 run fill -5 201 27 -5 201 27 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 27 3 201 27 minecraft:red_sand
execute if score #zs room matches 1 run fill -4 201 28 -3 201 28 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 28 2 201 31 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 29 -4 201 29 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 29 1 201 29 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 31 7 201 31 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 10 2 201 14 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 202 10 2 202 14 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 11 3 201 13 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 202 11 3 202 13 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 14 0 201 14 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 202 14 0 202 14 minecraft:red_sand
execute if score #zs room matches 1 run fill -5 201 15 -5 201 15 minecraft:sandstone
execute if score #zs room matches 1 run fill -5 202 15 -5 202 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -6 201 22 -6 201 26 minecraft:sandstone
execute if score #zs room matches 1 run fill -6 202 22 -6 202 26 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 23 -7 201 24 minecraft:sandstone
execute if score #zs room matches 1 run fill -11 202 23 -7 202 24 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 25 -7 201 25 minecraft:sandstone
execute if score #zs room matches 1 run fill -10 202 25 -7 202 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -5 201 25 -5 201 26 minecraft:sandstone
execute if score #zs room matches 1 run fill -5 202 25 -5 202 26 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 26 -7 201 26 minecraft:sandstone
execute if score #zs room matches 1 run fill -9 202 26 -7 202 26 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 26 7 201 30 minecraft:sandstone
execute if score #zs room matches 1 run fill 5 202 26 7 202 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 201 27 -8 201 28 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 202 27 -8 202 28 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 27 4 201 30 minecraft:sandstone
execute if score #zs room matches 1 run fill 4 202 27 4 202 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 28 -9 201 28 minecraft:sandstone
execute if score #zs room matches 1 run fill -9 202 28 -9 202 28 minecraft:red_sand
execute if score #zs room matches 1 run fill -5 201 28 -5 201 28 minecraft:sandstone
execute if score #zs room matches 1 run fill -5 202 28 -5 202 28 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 28 3 201 30 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 202 28 3 202 30 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 7 4 205 8 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 3 206 7 4 206 8 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 7 -9 206 7 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -10 207 7 -9 207 7 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 8 -9 206 8 minecraft:terracotta
execute if score #zs room matches 1 run fill -11 207 8 -9 207 8 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 9 -10 206 9 minecraft:terracotta
execute if score #zs room matches 1 run fill -11 207 9 -10 207 9 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 1 5 207 1 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 2 208 1 5 208 1 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 2 6 207 2 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 3 208 2 6 208 2 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 9 11 207 10 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 11 208 9 11 208 10 minecraft:red_sand
execute if score #zs room matches 1 run fill -7 201 27 -6 207 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -7 208 27 -6 208 27 minecraft:red_sand
execute if score #zs room matches 1 run fill -7 201 28 -7 207 28 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -7 208 28 -7 208 28 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 1 6 207 1 minecraft:terracotta
execute if score #zs room matches 1 run fill 6 208 1 6 208 1 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 2 2 207 2 minecraft:terracotta
execute if score #zs room matches 1 run fill 2 208 2 2 208 2 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 9 12 207 10 minecraft:terracotta
execute if score #zs room matches 1 run fill 12 208 9 12 208 10 minecraft:red_sand
execute if score #zs room matches 1 run fill -6 201 28 -6 207 28 minecraft:terracotta
execute if score #zs room matches 1 run fill -6 208 28 -6 208 28 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 186 14 -8 199 20 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 186 31 -11 199 36 minecraft:sandstone
execute if score #zs room matches 1 run fill -9 186 31 0 199 36 minecraft:sandstone
execute if score #zs room matches 1 run fill -14 186 15 -9 186 19 minecraft:sandstone
execute if score #zs room matches 1 run fill -14 187 15 -9 188 19 minecraft:sand
execute if score #zs room matches 1 run fill -14 189 15 -9 201 19 minecraft:air
execute if score #zs room matches 1 run fill -19 186 32 -12 186 35 minecraft:sandstone
execute if score #zs room matches 1 run fill -19 187 32 -12 188 35 minecraft:sand
execute if score #zs room matches 1 run fill -19 189 32 -12 201 35 minecraft:air
execute if score #zs room matches 1 run fill -8 186 32 -1 186 35 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 187 32 -1 188 35 minecraft:sand
execute if score #zs room matches 2 run fill -8 189 32 -1 201 35 minecraft:air
execute if score #zs room matches 3 positioned 6 201 32 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 4 positioned 10 201 5 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 9 201 15 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned 15 201 6 run function rlk:room/prop/sd_palm
execute if score #zs room matches 7 positioned -19 201 31 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned 7 201 23 run function rlk:room/prop/sd_rock
execute if score #zs room matches 9 positioned -2 201 28 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned 11 201 16 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 9 positioned -11 201 13 run function rlk:room/prop/sd_rock
execute if score #zs room matches 9 positioned 15 201 15 run function rlk:room/prop/sd_pots
execute if score #zs room matches 9 positioned 0 201 3 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned -7 201 13 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 9 positioned -14 201 30 run function rlk:room/prop/sd_rock
execute if score #zs room matches 9 positioned -5 202 18 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 9 positioned -3 201 6 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 9 positioned 4 203 27 run function rlk:room/prop/sd_rock
execute if score #zs room matches 9 positioned 5 201 38 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned 4 201 5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 9 201 13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -18 201 12 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 16 201 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 18 201 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 1 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -11 201 6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -2 201 12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -17 201 38 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -11 202 25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -9 201 31 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 6 201 22 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -7 201 37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 9 201 34 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -6 201 36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 15 201 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -6 201 36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 4 202 13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -1 201 22 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -3 201 33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -17 201 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -17 201 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -14 201 15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 2 202 26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -19 201 15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 run setblock -11 208 8 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock -11 208 9 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock -10 208 9 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock -9 208 8 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock -7 209 27 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 4 207 8 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 12 209 9 minecraft:dead_bush keep
return 10
