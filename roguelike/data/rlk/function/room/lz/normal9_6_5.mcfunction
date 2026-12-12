# 구역 건설 (normal9_6, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 20 -21 200 39 minecraft:red_sand
execute if score #zs room matches 2 run fill -40 201 20 -40 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -39 201 39 -21 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -39 201 20 -21 208 38 minecraft:air
execute if score #zs room matches 2 run fill -39 209 20 -21 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 20 -1 200 39 minecraft:red_sand
execute if score #zs room matches 3 run fill -1 201 20 -1 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -20 201 20 -2 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -20 201 39 -2 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -20 201 21 -2 208 38 minecraft:air
execute if score #zs room matches 4 run fill -20 209 21 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -34 200 25 -32 200 26 minecraft:sandstone
execute if score #zs room matches 4 run fill -34 200 19 -32 200 20 minecraft:sand
execute if score #zs room matches 4 run fill -29 200 31 -25 200 32 minecraft:sand
execute if score #zs room matches 4 run fill -12 200 22 -11 200 24 minecraft:sand
execute if score #zs room matches 4 run fill -39 200 35 -36 200 38 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill -24 200 32 -21 200 35 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -40 202 4 -40 203 8 minecraft:terracotta
execute if score #zs room matches 4 run fill -40 204 10 -40 207 15 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -40 206 1 -40 208 6 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill -21 207 8 -21 207 8 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -21 210 2 -21 210 5 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill -21 206 11 -21 209 11 minecraft:terracotta
execute if score #zs room matches 4 run fill -23 202 0 -23 203 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -32 201 0 -27 201 0 minecraft:terracotta
execute if score #zs room matches 4 run fill -37 210 0 -35 210 0 minecraft:sandstone
execute if score #zs room matches 4 run fill -33 202 0 -29 205 0 minecraft:sandstone
execute if score #zs room matches 4 run fill -40 206 24 -40 208 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -40 203 26 -40 205 30 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -40 207 20 -40 208 23 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -40 209 36 -40 210 37 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -40 201 22 -40 203 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -40 202 29 -40 205 34 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill -26 208 39 -22 210 39 minecraft:sandstone
execute if score #zs room matches 4 run fill -30 202 39 -26 202 39 minecraft:sandstone
execute if score #zs room matches 4 run fill -1 206 28 -1 209 31 minecraft:sandstone
execute if score #zs room matches 4 run fill -1 207 35 -1 209 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -1 207 22 -1 210 26 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -3 208 20 -2 210 20 minecraft:sandstone
execute if score #zs room matches 4 run fill -4 207 20 -3 207 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -18 205 20 -14 208 20 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -4 206 20 -3 209 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -16 201 39 -12 203 39 minecraft:sandstone
execute if score #zs room matches 4 run fill -14 208 39 -9 210 39 minecraft:terracotta
execute if score #zs room matches 4 run fill -15 210 39 -14 210 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -19 201 39 -15 202 39 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 4 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 39 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 20 -21 210 38 minecraft:air
execute if score #zs room matches 4 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 20 -2 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 21 -2 210 38 minecraft:air
execute if score #zs room matches 4 run fill -32 201 7 -32 201 8 minecraft:red_sand
execute if score #zs room matches 4 run fill -34 201 8 -33 201 8 minecraft:red_sand
execute if score #zs room matches 4 run fill -31 201 8 -30 201 8 minecraft:red_sand
execute if score #zs room matches 4 run fill -35 201 9 -34 201 9 minecraft:red_sand
execute if score #zs room matches 4 run fill -30 201 9 -29 201 9 minecraft:red_sand
execute if score #zs room matches 4 run fill -35 201 10 -35 201 12 minecraft:red_sand
execute if score #zs room matches 4 run fill -29 201 10 -29 201 12 minecraft:red_sand
execute if score #zs room matches 4 run fill -36 201 11 -36 201 11 minecraft:red_sand
execute if score #zs room matches 4 run fill -28 201 11 -28 201 11 minecraft:red_sand
execute if score #zs room matches 4 run fill -34 201 12 -30 201 12 minecraft:red_sand
execute if score #zs room matches 4 run fill -25 201 16 -23 201 17 minecraft:red_sand
execute if score #zs room matches 4 run fill -27 201 17 -26 201 17 minecraft:red_sand
execute if score #zs room matches 4 run fill -22 201 17 -22 201 17 minecraft:red_sand
execute if score #zs room matches 4 run fill -28 201 18 -27 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -28 201 19 -28 201 19 minecraft:red_sand
execute if score #zs room matches 4 run fill -30 201 20 -29 201 20 minecraft:red_sand
execute if score #zs room matches 4 run fill -30 201 21 -30 201 25 minecraft:red_sand
execute if score #zs room matches 4 run fill -18 201 21 -18 201 25 minecraft:red_sand
execute if score #zs room matches 4 run fill -9 201 21 -3 201 23 minecraft:red_sand
execute if score #zs room matches 5 run fill -31 201 22 -31 201 24 minecraft:red_sand
execute if score #zs room matches 5 run fill -17 201 22 -17 201 24 minecraft:red_sand
execute if score #zs room matches 5 run fill -10 201 22 -10 201 24 minecraft:red_sand
execute if score #zs room matches 5 run fill -2 201 22 -2 201 23 minecraft:red_sand
execute if score #zs room matches 5 run fill -9 201 24 -7 201 26 minecraft:red_sand
execute if score #zs room matches 5 run fill -29 201 25 -26 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill -20 201 25 -19 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill -25 201 26 -25 201 30 minecraft:red_sand
execute if score #zs room matches 5 run fill -21 201 26 -21 201 29 minecraft:red_sand
execute if score #zs room matches 5 run fill -13 201 26 -11 201 27 minecraft:red_sand
execute if score #zs room matches 5 run fill -10 201 27 -9 201 27 minecraft:red_sand
execute if score #zs room matches 5 run fill -7 201 27 -7 201 27 minecraft:red_sand
execute if score #zs room matches 5 run fill -13 201 28 -13 201 33 minecraft:red_sand
execute if score #zs room matches 5 run fill -24 201 29 -22 201 29 minecraft:red_sand
execute if score #zs room matches 5 run fill -8 201 29 -8 201 33 minecraft:red_sand
execute if score #zs room matches 5 run fill -24 201 30 -23 201 30 minecraft:red_sand
execute if score #zs room matches 5 run fill -9 201 30 -9 201 32 minecraft:red_sand
execute if score #zs room matches 5 run fill -17 201 34 -14 201 35 minecraft:red_sand
execute if score #zs room matches 5 run fill -32 201 35 -26 201 38 minecraft:red_sand
execute if score #zs room matches 5 run fill -13 201 35 -10 201 35 minecraft:red_sand
execute if score #zs room matches 5 run fill -12 201 36 -11 201 36 minecraft:red_sand
execute if score #zs room matches 5 run fill -33 201 9 -31 201 11 minecraft:sandstone
execute if score #zs room matches 5 run fill -33 202 9 -31 202 11 minecraft:red_sand
execute if score #zs room matches 5 run fill -34 201 10 -34 201 11 minecraft:sandstone
execute if score #zs room matches 5 run fill -34 202 10 -34 202 11 minecraft:red_sand
execute if score #zs room matches 5 run fill -30 201 10 -30 201 11 minecraft:sandstone
execute if score #zs room matches 5 run fill -30 202 10 -30 202 11 minecraft:red_sand
execute if score #zs room matches 5 run fill -26 201 18 -22 201 19 minecraft:sandstone
execute if score #zs room matches 5 run fill -26 202 18 -22 202 19 minecraft:red_sand
execute if score #zs room matches 5 run fill -27 201 19 -27 201 20 minecraft:sandstone
execute if score #zs room matches 5 run fill -27 202 19 -27 202 20 minecraft:red_sand
execute if score #zs room matches 5 run fill -28 201 20 -28 201 24 minecraft:sandstone
execute if score #zs room matches 5 run fill -28 202 20 -28 202 24 minecraft:red_sand
execute if score #zs room matches 5 run fill -21 201 20 -21 201 20 minecraft:sandstone
execute if score #zs room matches 5 run fill -21 202 20 -21 202 20 minecraft:red_sand
execute if score #zs room matches 5 run fill -29 201 21 -29 201 24 minecraft:sandstone
execute if score #zs room matches 5 run fill -29 202 21 -29 202 24 minecraft:red_sand
execute if score #zs room matches 5 run fill -20 201 21 -19 201 24 minecraft:sandstone
execute if score #zs room matches 5 run fill -20 202 21 -19 202 24 minecraft:red_sand
execute if score #zs room matches 5 run fill -25 201 25 -25 201 25 minecraft:sandstone
execute if score #zs room matches 5 run fill -25 202 25 -25 202 25 minecraft:red_sand
execute if score #zs room matches 5 run fill -21 201 25 -21 201 25 minecraft:sandstone
execute if score #zs room matches 5 run fill -21 202 25 -21 202 25 minecraft:red_sand
execute if score #zs room matches 5 run fill -24 201 26 -24 201 28 minecraft:sandstone
execute if score #zs room matches 5 run fill -24 202 26 -24 202 28 minecraft:red_sand
execute if score #zs room matches 5 run fill -22 201 26 -22 201 28 minecraft:sandstone
execute if score #zs room matches 5 run fill -22 202 26 -22 202 28 minecraft:red_sand
execute if score #zs room matches 5 run fill -23 201 27 -23 201 28 minecraft:sandstone
execute if score #zs room matches 5 run fill -23 202 27 -23 202 28 minecraft:red_sand
execute if score #zs room matches 5 run fill -12 201 28 -11 201 34 minecraft:sandstone
execute if score #zs room matches 5 run fill -12 202 28 -11 202 34 minecraft:red_sand
execute if score #zs room matches 5 run fill -10 201 30 -10 201 33 minecraft:sandstone
execute if score #zs room matches 5 run fill -10 202 30 -10 202 33 minecraft:red_sand
execute if score #zs room matches 5 run fill -13 201 34 -13 201 34 minecraft:sandstone
execute if score #zs room matches 5 run fill -13 202 34 -13 202 34 minecraft:red_sand
execute if score #zs room matches 5 run fill -26 201 20 -22 202 21 minecraft:sandstone
execute if score #zs room matches 5 run fill -26 203 20 -22 203 21 minecraft:red_sand
execute if score #zs room matches 5 run fill -27 201 21 -27 202 22 minecraft:sandstone
execute if score #zs room matches 5 run fill -27 203 21 -27 203 22 minecraft:red_sand
execute if score #zs room matches 5 run fill -21 201 21 -21 202 24 minecraft:sandstone
execute if score #zs room matches 5 run fill -21 203 21 -21 203 24 minecraft:red_sand
execute if score #zs room matches 5 run fill -24 201 22 -22 202 25 minecraft:sandstone
execute if score #zs room matches 5 run fill -24 203 22 -22 203 25 minecraft:red_sand
execute if score #zs room matches 5 run fill -25 201 24 -25 202 24 minecraft:sandstone
execute if score #zs room matches 5 run fill -25 203 24 -25 203 24 minecraft:red_sand
execute if score #zs room matches 5 run fill -23 201 26 -23 202 26 minecraft:sandstone
execute if score #zs room matches 5 run fill -23 203 26 -23 203 26 minecraft:red_sand
execute if score #zs room matches 5 run fill -36 201 8 -35 205 8 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -36 206 8 -35 206 8 minecraft:red_sand
execute if score #zs room matches 5 run fill -21 201 36 -19 205 38 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -21 206 36 -19 206 38 minecraft:red_sand
execute if score #zs room matches 5 run fill -36 201 7 -35 205 7 minecraft:terracotta
execute if score #zs room matches 5 run fill -36 206 7 -35 206 7 minecraft:red_sand
execute if score #zs room matches 5 run fill -22 201 36 -22 205 38 minecraft:terracotta
execute if score #zs room matches 5 run fill -22 206 36 -22 206 38 minecraft:red_sand
execute if score #zs room matches 5 run fill -9 201 33 -9 206 35 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -9 207 33 -9 207 35 minecraft:red_sand
execute if score #zs room matches 5 run fill -10 201 34 -10 206 34 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -10 207 34 -10 207 34 minecraft:red_sand
execute if score #zs room matches 5 run fill -8 201 34 -8 206 34 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -8 207 34 -8 207 34 minecraft:red_sand
execute if score #zs room matches 5 run fill -16 201 36 -13 206 37 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -16 207 36 -13 207 37 minecraft:red_sand
execute if score #zs room matches 5 run fill -15 201 38 -13 206 38 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -15 207 38 -13 207 38 minecraft:red_sand
execute if score #zs room matches 5 run fill -16 201 38 -16 206 38 minecraft:terracotta
execute if score #zs room matches 5 run fill -16 207 38 -16 207 38 minecraft:red_sand
execute if score #zs room matches 5 run fill -26 201 22 -25 207 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -26 208 22 -25 208 23 minecraft:red_sand
execute if score #zs room matches 5 run fill -27 201 23 -27 207 24 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -27 208 23 -27 208 24 minecraft:red_sand
execute if score #zs room matches 5 run fill -26 201 24 -26 207 24 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -26 208 24 -26 208 24 minecraft:red_sand
execute if score #zs room matches 5 run fill -37 201 28 -37 207 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -37 208 28 -37 208 29 minecraft:red_sand
execute if score #zs room matches 5 run fill -10 201 28 -9 207 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -10 208 28 -9 208 29 minecraft:red_sand
execute if score #zs room matches 5 run fill -36 201 28 -36 207 29 minecraft:terracotta
execute if score #zs room matches 5 run fill -36 208 28 -36 208 29 minecraft:red_sand
execute if score #zs room matches 5 positioned -7 202 23 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned -32 201 16 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 5 positioned -28 201 16 run function rlk:room/prop/sd_pots
execute if score #zs room matches 5 positioned -37 201 5 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned -33 201 35 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned -33 201 24 run function rlk:room/prop/sd_pots
execute if score #zs room matches 5 positioned -32 201 6 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 5 positioned -36 201 15 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 5 positioned -37 201 21 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned -2 201 33 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -8 202 22 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -37 201 38 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -33 201 23 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -30 201 27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -25 201 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -27 201 26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -10 201 21 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -15 201 33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -39 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -18 201 30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -17 201 21 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -28 201 6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -15 202 35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -32 202 36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -11 201 21 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -38 201 10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -32 201 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 run setblock -37 209 29 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -36 207 8 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -35 207 7 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -26 209 22 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -26 209 23 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -26 209 24 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -25 209 23 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -22 207 37 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -22 207 38 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -21 207 38 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -16 208 36 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -15 208 37 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -14 208 38 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -10 209 28 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -10 209 29 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -10 208 34 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -9 209 29 minecraft:dead_bush keep
return 6
