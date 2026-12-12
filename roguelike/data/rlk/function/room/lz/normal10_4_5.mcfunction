# 구역 건설 (normal10_4, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:red_sand
execute if score #zs room matches 2 run fill 0 201 -20 0 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 -1 18 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:red_sand
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 20 201 -40 38 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 20 201 -21 38 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 20 201 -39 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -39 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 25 200 -33 26 200 -30 minecraft:sandstone
execute if score #zs room matches 4 run fill 9 200 -6 10 200 -4 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 12 200 -37 13 200 -34 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 22 200 -27 23 200 -25 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 9 200 -37 10 200 -36 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 27 200 -38 30 200 -36 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 17 200 -26 21 200 -23 minecraft:sandstone
execute if score #zs room matches 4 run fill 6 200 -33 9 200 -31 minecraft:sandstone
execute if score #zs room matches 4 run fill 20 200 -24 21 200 -22 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 0 201 -36 0 204 -32 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill 0 207 -38 0 209 -36 minecraft:sandstone
execute if score #zs room matches 4 run fill 0 209 -27 0 210 -22 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 0 201 -38 0 201 -34 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 18 201 -40 18 202 -40 minecraft:sandstone
execute if score #zs room matches 4 run fill 4 201 -40 7 201 -40 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 2 209 -40 7 210 -40 minecraft:terracotta
execute if score #zs room matches 4 run fill 2 203 -40 4 203 -40 minecraft:sandstone
execute if score #zs room matches 4 run fill 0 204 -14 0 204 -10 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 0 201 -17 0 203 -12 minecraft:terracotta
execute if score #zs room matches 4 run fill 0 201 -8 0 202 -3 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 0 209 -17 0 210 -12 minecraft:sandstone
execute if score #zs room matches 4 run fill 19 201 -18 19 202 -18 minecraft:sandstone
execute if score #zs room matches 4 run fill 19 206 -11 19 208 -8 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 19 201 -17 19 201 -16 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 19 201 -8 19 201 -4 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 12 202 -1 17 202 -1 minecraft:terracotta
execute if score #zs room matches 4 run fill 13 206 -1 13 209 -1 minecraft:sandstone
execute if score #zs room matches 4 run fill 39 201 -23 39 203 -21 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 39 208 -36 39 210 -32 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 39 201 -30 39 204 -26 minecraft:sandstone
execute if score #zs room matches 4 run fill 39 205 -30 39 208 -29 minecraft:terracotta
execute if score #zs room matches 4 run fill 39 201 -24 39 204 -23 minecraft:sandstone
execute if score #zs room matches 4 run fill 28 203 -40 31 205 -40 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 29 204 -40 32 207 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 27 207 -40 27 210 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 23 206 -40 23 209 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 29 206 -40 31 209 -40 minecraft:sandstone
execute if score #zs room matches 4 run fill 34 201 -21 34 204 -21 minecraft:sandstone
execute if score #zs room matches 4 run fill 30 206 -21 30 207 -21 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill 35 209 -21 35 209 -21 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -39 19 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -39 38 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 15 201 -39 16 201 -39 minecraft:red_sand
execute if score #zs room matches 4 run fill 22 201 -39 23 201 -39 minecraft:red_sand
execute if score #zs room matches 4 run fill 14 201 -38 15 201 -36 minecraft:red_sand
execute if score #zs room matches 4 run fill 23 201 -38 23 201 -34 minecraft:red_sand
execute if score #zs room matches 4 run fill 35 201 -38 38 201 -38 minecraft:red_sand
execute if score #zs room matches 4 run fill 34 201 -37 36 201 -37 minecraft:red_sand
execute if score #zs room matches 4 run fill 38 201 -37 38 201 -37 minecraft:red_sand
execute if score #zs room matches 4 run fill 33 201 -36 34 201 -35 minecraft:red_sand
execute if score #zs room matches 4 run fill 15 201 -35 16 201 -34 minecraft:red_sand
execute if score #zs room matches 4 run fill 22 201 -35 22 201 -33 minecraft:red_sand
execute if score #zs room matches 4 run fill 17 201 -34 17 201 -33 minecraft:red_sand
execute if score #zs room matches 4 run fill 21 201 -34 21 201 -33 minecraft:red_sand
execute if score #zs room matches 4 run fill 33 201 -34 33 201 -32 minecraft:red_sand
execute if score #zs room matches 4 run fill 16 201 -33 16 201 -33 minecraft:red_sand
execute if score #zs room matches 4 run fill 18 201 -33 20 201 -32 minecraft:red_sand
execute if score #zs room matches 5 run fill 34 201 -33 34 201 -31 minecraft:red_sand
execute if score #zs room matches 5 run fill 35 201 -31 35 201 -30 minecraft:red_sand
execute if score #zs room matches 5 run fill 6 201 -25 13 201 -25 minecraft:red_sand
execute if score #zs room matches 5 run fill 4 201 -24 6 201 -24 minecraft:red_sand
execute if score #zs room matches 5 run fill 12 201 -24 14 201 -24 minecraft:red_sand
execute if score #zs room matches 5 run fill 4 201 -23 5 201 -23 minecraft:red_sand
execute if score #zs room matches 5 run fill 13 201 -23 14 201 -23 minecraft:red_sand
execute if score #zs room matches 5 run fill 3 201 -22 4 201 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill 14 201 -22 15 201 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill 3 201 -21 3 201 -16 minecraft:red_sand
execute if score #zs room matches 5 run fill 15 201 -21 15 201 -16 minecraft:red_sand
execute if score #zs room matches 5 run fill 4 201 -16 4 201 -15 minecraft:red_sand
execute if score #zs room matches 5 run fill 14 201 -16 14 201 -15 minecraft:red_sand
execute if score #zs room matches 5 run fill 5 201 -15 5 201 -14 minecraft:red_sand
execute if score #zs room matches 5 run fill 13 201 -15 13 201 -14 minecraft:red_sand
execute if score #zs room matches 5 run fill 6 201 -14 6 201 -13 minecraft:red_sand
execute if score #zs room matches 5 run fill 12 201 -14 12 201 -13 minecraft:red_sand
execute if score #zs room matches 5 run fill 7 201 -13 11 201 -13 minecraft:red_sand
execute if score #zs room matches 5 run fill 17 201 -39 21 201 -35 minecraft:sandstone
execute if score #zs room matches 5 run fill 17 202 -39 21 202 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill 16 201 -38 16 201 -36 minecraft:sandstone
execute if score #zs room matches 5 run fill 16 202 -38 16 202 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill 22 201 -38 22 201 -36 minecraft:sandstone
execute if score #zs room matches 5 run fill 22 202 -38 22 202 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill 37 201 -37 37 201 -35 minecraft:sandstone
execute if score #zs room matches 5 run fill 37 202 -37 37 202 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill 35 201 -36 36 201 -35 minecraft:sandstone
execute if score #zs room matches 5 run fill 35 202 -36 36 202 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill 38 201 -36 38 201 -35 minecraft:sandstone
execute if score #zs room matches 5 run fill 38 202 -36 38 202 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill 18 201 -34 20 201 -34 minecraft:sandstone
execute if score #zs room matches 5 run fill 18 202 -34 20 202 -34 minecraft:red_sand
execute if score #zs room matches 5 run fill 34 201 -34 35 201 -34 minecraft:sandstone
execute if score #zs room matches 5 run fill 34 202 -34 35 202 -34 minecraft:red_sand
execute if score #zs room matches 5 run fill 35 201 -33 35 201 -32 minecraft:sandstone
execute if score #zs room matches 5 run fill 35 202 -33 35 202 -32 minecraft:red_sand
execute if score #zs room matches 5 run fill 7 201 -24 11 201 -23 minecraft:sandstone
execute if score #zs room matches 5 run fill 7 202 -24 11 202 -23 minecraft:red_sand
execute if score #zs room matches 5 run fill 6 201 -23 6 201 -21 minecraft:sandstone
execute if score #zs room matches 5 run fill 6 202 -23 6 202 -21 minecraft:red_sand
execute if score #zs room matches 5 run fill 12 201 -23 12 201 -21 minecraft:sandstone
execute if score #zs room matches 5 run fill 12 202 -23 12 202 -21 minecraft:red_sand
execute if score #zs room matches 5 run fill 5 201 -22 5 201 -16 minecraft:sandstone
execute if score #zs room matches 5 run fill 5 202 -22 5 202 -16 minecraft:red_sand
execute if score #zs room matches 5 run fill 7 201 -22 7 201 -22 minecraft:sandstone
execute if score #zs room matches 5 run fill 7 202 -22 7 202 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill 11 201 -22 11 201 -22 minecraft:sandstone
execute if score #zs room matches 5 run fill 11 202 -22 11 202 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill 13 201 -22 13 201 -16 minecraft:sandstone
execute if score #zs room matches 5 run fill 13 202 -22 13 202 -16 minecraft:red_sand
execute if score #zs room matches 5 run fill 4 201 -21 4 201 -17 minecraft:sandstone
execute if score #zs room matches 5 run fill 4 202 -21 4 202 -17 minecraft:red_sand
execute if score #zs room matches 5 run fill 14 201 -21 14 201 -17 minecraft:sandstone
execute if score #zs room matches 5 run fill 14 202 -21 14 202 -17 minecraft:red_sand
execute if score #zs room matches 5 run fill 6 201 -17 6 201 -15 minecraft:sandstone
execute if score #zs room matches 5 run fill 6 202 -17 6 202 -15 minecraft:red_sand
execute if score #zs room matches 5 run fill 12 201 -17 12 201 -15 minecraft:sandstone
execute if score #zs room matches 5 run fill 12 202 -17 12 202 -15 minecraft:red_sand
execute if score #zs room matches 5 run fill 7 201 -16 7 201 -14 minecraft:sandstone
execute if score #zs room matches 5 run fill 7 202 -16 7 202 -14 minecraft:red_sand
execute if score #zs room matches 5 run fill 11 201 -16 11 201 -14 minecraft:sandstone
execute if score #zs room matches 5 run fill 11 202 -16 11 202 -14 minecraft:red_sand
execute if score #zs room matches 5 run fill 8 201 -15 10 201 -14 minecraft:sandstone
execute if score #zs room matches 5 run fill 8 202 -15 10 202 -14 minecraft:red_sand
execute if score #zs room matches 5 run fill 8 201 -22 10 202 -16 minecraft:sandstone
execute if score #zs room matches 5 run fill 8 203 -22 10 203 -16 minecraft:red_sand
execute if score #zs room matches 5 run fill 7 201 -21 7 202 -17 minecraft:sandstone
execute if score #zs room matches 5 run fill 7 203 -21 7 203 -17 minecraft:red_sand
execute if score #zs room matches 5 run fill 11 201 -21 11 202 -17 minecraft:sandstone
execute if score #zs room matches 5 run fill 11 203 -21 11 203 -17 minecraft:red_sand
execute if score #zs room matches 5 run fill 6 201 -20 6 202 -18 minecraft:sandstone
execute if score #zs room matches 5 run fill 6 203 -20 6 203 -18 minecraft:red_sand
execute if score #zs room matches 5 run fill 12 201 -20 12 202 -18 minecraft:sandstone
execute if score #zs room matches 5 run fill 12 203 -20 12 203 -18 minecraft:red_sand
execute if score #zs room matches 5 run fill 1 201 -11 2 205 -8 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 1 206 -11 2 206 -8 minecraft:red_sand
execute if score #zs room matches 5 run fill 3 201 -10 3 205 -8 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 3 206 -10 3 206 -8 minecraft:red_sand
execute if score #zs room matches 5 run fill 3 201 -11 3 205 -11 minecraft:terracotta
execute if score #zs room matches 5 run fill 3 206 -11 3 206 -11 minecraft:red_sand
execute if score #zs room matches 5 run fill 36 201 -32 38 207 -30 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 36 208 -32 38 208 -30 minecraft:red_sand
execute if score #zs room matches 5 run fill 1 201 -20 1 207 -18 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 1 208 -20 1 208 -18 minecraft:red_sand
execute if score #zs room matches 5 run fill 36 201 -34 38 207 -33 minecraft:terracotta
execute if score #zs room matches 5 run fill 36 208 -34 38 208 -33 minecraft:red_sand
execute if score #zs room matches 5 run fill 1 201 -22 1 207 -21 minecraft:terracotta
execute if score #zs room matches 5 run fill 1 208 -22 1 208 -21 minecraft:red_sand
execute if score #zs room matches 5 positioned 10 201 -37 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 13 201 -13 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 5 positioned 16 201 -22 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned 16 201 -27 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 5 positioned 26 201 -32 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 5 positioned 22 201 -25 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned 4 201 -39 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 5 positioned 4 201 -3 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned 15 201 -32 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 5 positioned 22 203 -36 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned 28 201 -30 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 5 positioned 6 201 -35 run function rlk:room/prop/sd_palm
execute if score #zs room matches 5 positioned 26 201 -35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 4 201 -26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 22 201 -30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 37 201 -25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 16 201 -26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 8 201 -5 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 3 202 -19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 13 201 -7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 21 203 -38 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 25 201 -32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 30 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 37 203 -36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 26 201 -35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 8 201 -34 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 21 201 -28 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 25 201 -27 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 16 201 -5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 36 201 -26 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 29 201 -26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 30 201 -35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 run setblock 1 209 -21 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 1 207 -10 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 2 207 -11 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 3 207 -10 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 3 207 -8 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 36 209 -31 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 37 209 -33 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 38 209 -33 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 38 209 -32 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 38 209 -31 minecraft:dead_bush keep
return 6
