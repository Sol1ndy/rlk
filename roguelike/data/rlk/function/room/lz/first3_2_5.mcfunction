# 구역 건설 (first3_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 20 -1 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 39 -1 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 21 -1 208 38 minecraft:air
execute if score #zs room matches 1 run fill -19 209 21 -1 209 38 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 1 18 208 19 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 0 201 39 18 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 0 201 20 18 208 38 minecraft:air
execute if score #zs room matches 1 run fill 0 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 25 4 200 27 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 7 200 6 10 200 9 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -6 200 24 -4 200 25 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 207 20 -20 210 24 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -20 204 20 -20 207 20 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -20 205 20 -20 206 21 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -20 205 20 -20 208 25 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -5 209 20 -1 210 20 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -3 208 20 -3 210 20 minecraft:terracotta
execute if score #zs room matches 1 run fill -6 204 20 -5 205 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -19 202 20 -14 202 20 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -19 202 39 -19 202 39 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -5 206 39 -1 206 39 minecraft:sandstone
execute if score #zs room matches 1 run fill -13 209 39 -12 210 39 minecraft:sandstone
execute if score #zs room matches 1 run fill -17 210 39 -15 210 39 minecraft:sandstone
execute if score #zs room matches 1 run fill -4 210 39 -1 210 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -18 201 39 -17 204 39 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 0 208 12 0 208 13 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 0 201 4 0 204 6 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 0 201 13 0 202 13 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 0 203 9 0 206 14 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 19 202 5 19 202 9 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 210 10 19 210 14 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 19 207 9 19 207 9 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 19 204 5 19 206 9 minecraft:sandstone
execute if score #zs room matches 1 run fill 4 202 0 8 205 0 minecraft:sandstone
execute if score #zs room matches 1 run fill 4 208 0 8 210 0 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 202 0 2 205 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 3 210 0 8 210 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 7 202 0 9 202 0 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 8 201 0 8 204 0 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 19 205 35 19 206 35 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 19 204 29 19 204 33 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 19 204 38 19 204 39 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 207 30 19 210 33 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 19 202 38 19 203 39 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 19 206 20 19 208 21 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 2 201 39 7 203 39 minecraft:terracotta
execute if score #zs room matches 1 run fill 2 203 39 7 203 39 minecraft:terracotta
execute if score #zs room matches 1 run fill 14 202 39 14 204 39 minecraft:terracotta
execute if score #zs room matches 1 run fill 18 210 39 18 210 39 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 4 203 39 6 205 39 minecraft:terracotta
execute if score #zs room matches 1 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 20 -1 210 20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 39 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 21 -1 210 38 minecraft:air
execute if score #zs room matches 1 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 1 18 210 19 minecraft:air
execute if score #zs room matches 1 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 0 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 0 210 20 18 210 38 minecraft:air
execute if score #zs room matches 1 run fill 15 201 1 15 201 10 minecraft:red_sand
execute if score #zs room matches 1 run fill 16 201 7 16 201 10 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 8 14 201 10 minecraft:red_sand
execute if score #zs room matches 1 run fill 17 201 8 18 201 9 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 9 11 201 10 minecraft:red_sand
execute if score #zs room matches 1 run fill 17 201 10 17 201 10 minecraft:red_sand
execute if score #zs room matches 1 run fill 15 201 26 17 201 27 minecraft:red_sand
execute if score #zs room matches 1 run fill 18 201 27 18 201 27 minecraft:red_sand
execute if score #zs room matches 1 run fill 15 201 28 15 201 34 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 31 5 201 37 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 32 -5 201 32 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 32 4 201 37 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 201 33 -4 201 38 minecraft:red_sand
execute if score #zs room matches 1 run fill 16 201 33 18 201 33 minecraft:red_sand
execute if score #zs room matches 1 run fill -3 201 34 -3 201 38 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 34 3 201 36 minecraft:red_sand
execute if score #zs room matches 1 run fill 16 201 34 17 201 34 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 35 13 201 36 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 37 12 201 37 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 38 12 201 38 minecraft:red_sand
execute if score #zs room matches 1 run fill 16 201 1 18 201 6 minecraft:sandstone
execute if score #zs room matches 1 run fill 16 202 1 18 202 6 minecraft:red_sand
execute if score #zs room matches 1 run fill 17 201 7 18 201 7 minecraft:sandstone
execute if score #zs room matches 1 run fill 17 202 7 18 202 7 minecraft:red_sand
execute if score #zs room matches 1 run fill 16 201 28 18 201 32 minecraft:sandstone
execute if score #zs room matches 1 run fill 16 202 28 18 202 32 minecraft:red_sand
execute if score #zs room matches 1 run fill -7 201 28 -7 206 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -7 207 28 -7 207 29 minecraft:red_sand
execute if score #zs room matches 1 run fill -6 201 28 -6 206 29 minecraft:terracotta
execute if score #zs room matches 1 run fill -6 207 28 -6 207 29 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 23 11 207 24 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 11 208 23 11 208 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 38 5 207 38 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 3 208 38 5 208 38 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 23 12 207 24 minecraft:terracotta
execute if score #zs room matches 1 run fill 12 208 23 12 208 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 38 7 207 38 minecraft:terracotta
execute if score #zs room matches 1 run fill 6 208 38 7 208 38 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 186 12 19 199 20 minecraft:sandstone
execute if score #zs room matches 1 run fill -18 186 20 -12 199 25 minecraft:sandstone
execute if score #zs room matches 1 run fill -18 186 27 -12 199 33 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 186 34 -10 199 39 minecraft:sandstone
execute if score #zs room matches 1 run fill 13 186 13 18 186 19 minecraft:sandstone
execute if score #zs room matches 1 run fill 13 187 13 18 188 19 minecraft:sand
execute if score #zs room matches 1 run fill 13 189 13 18 201 19 minecraft:air
execute if score #zs room matches 1 run fill -17 186 21 -13 186 24 minecraft:sandstone
execute if score #zs room matches 1 run fill -17 187 21 -13 188 24 minecraft:sand
execute if score #zs room matches 1 run fill -17 189 21 -13 201 24 minecraft:air
execute if score #zs room matches 1 run fill -17 186 28 -13 186 32 minecraft:sandstone
execute if score #zs room matches 1 run fill -17 187 28 -13 188 32 minecraft:sand
execute if score #zs room matches 1 run fill -17 189 28 -13 201 32 minecraft:air
execute if score #zs room matches 1 run fill -19 186 35 -11 186 38 minecraft:sandstone
execute if score #zs room matches 1 run fill -19 187 35 -11 188 38 minecraft:sand
execute if score #zs room matches 2 run fill -19 189 35 -11 201 38 minecraft:air
execute if score #zs room matches 3 positioned 5 201 23 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 4 positioned -5 202 36 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned -9 201 33 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned 6 201 5 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 7 positioned 0 201 25 run function rlk:room/prop/sd_palm
execute if score #zs room matches 8 positioned 8 201 1 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 9 positioned 18 203 31 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned 3 201 28 run function rlk:room/prop/sd_rock
execute if score #zs room matches 9 positioned -4 201 21 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned -1 201 35 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 9 positioned -17 201 25 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 9 positioned 7 201 18 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned -6 202 34 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned -17 201 22 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 1 201 12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 18 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 11 201 22 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 9 201 26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 4 201 14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 11 201 32 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -11 201 33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 7 201 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -1 201 22 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -3 202 35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 1 201 6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 13 201 19 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 17 203 30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 12 201 25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 11 202 35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -9 201 27 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 8 201 15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -18 201 32 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 18 201 37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 run setblock -7 208 29 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 12 209 24 minecraft:dead_bush keep
return 10
