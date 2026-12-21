# 구역 건설 (normal26_6, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -59 -2 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -59 -2 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -40 -1 200 -21 minecraft:red_sand
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -21 -1 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -40 -1 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -40 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -40 19 200 -21 minecraft:red_sand
execute if score #zs room matches 3 run fill 19 201 -40 19 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 0 201 -40 18 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 0 201 -21 18 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 0 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -7 200 -49 -3 200 -46 minecraft:sand
execute if score #zs room matches 4 run fill -12 200 -28 -11 200 -27 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill -19 200 -29 -18 200 -28 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -10 200 -47 -6 200 -46 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -20 202 -47 -20 204 -43 minecraft:sandstone
execute if score #zs room matches 4 run fill -20 205 -48 -20 206 -46 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -20 202 -59 -20 204 -56 minecraft:terracotta
execute if score #zs room matches 4 run fill -20 203 -48 -20 204 -47 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -20 204 -44 -20 204 -44 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -1 202 -47 -1 205 -45 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -1 207 -48 -1 208 -43 minecraft:sandstone
execute if score #zs room matches 4 run fill -1 203 -50 -1 205 -47 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -3 206 -60 -3 208 -60 minecraft:sandstone
execute if score #zs room matches 4 run fill -17 206 -60 -16 206 -60 minecraft:sandstone
execute if score #zs room matches 4 run fill -14 210 -60 -11 210 -60 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -15 206 -60 -10 209 -60 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -10 207 -60 -5 207 -60 minecraft:terracotta
execute if score #zs room matches 4 run fill -17 208 -60 -16 208 -60 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -20 201 -23 -20 201 -23 minecraft:terracotta
execute if score #zs room matches 4 run fill -20 210 -29 -20 210 -28 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -20 206 -39 -20 206 -38 minecraft:sandstone
execute if score #zs room matches 4 run fill -20 206 -28 -20 209 -28 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -20 210 -35 -20 210 -30 minecraft:terracotta
execute if score #zs room matches 4 run fill -6 210 -21 -2 210 -21 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -6 208 -21 -4 210 -21 minecraft:sandstone
execute if score #zs room matches 4 run fill -13 207 -21 -8 209 -21 minecraft:sandstone
execute if score #zs room matches 4 run fill -3 208 -21 -2 208 -21 minecraft:sandstone
execute if score #zs room matches 4 run fill -20 208 -21 -20 210 -21 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 19 210 -27 19 210 -23 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 19 210 -30 19 210 -27 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 19 205 -35 19 206 -33 minecraft:sandstone
execute if score #zs room matches 4 run fill 19 202 -37 19 203 -34 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 19 209 -25 19 210 -21 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill 19 206 -39 19 208 -37 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 9 206 -40 13 206 -40 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 10 201 -40 14 201 -40 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill 2 206 -40 7 209 -40 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 8 208 -21 8 210 -21 minecraft:sandstone
execute if score #zs room matches 4 run fill 19 207 -21 19 209 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 15 209 -21 16 210 -21 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 14 203 -21 18 203 -21 minecraft:terracotta
execute if score #zs room matches 4 run fill 18 203 -21 19 206 -21 minecraft:terracotta
execute if score #zs room matches 4 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -1 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -17 201 -59 -11 201 -59 minecraft:red_sand
execute if score #zs room matches 4 run fill -18 201 -58 -16 201 -58 minecraft:red_sand
execute if score #zs room matches 4 run fill -12 201 -58 -10 201 -58 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 -57 -18 201 -57 minecraft:red_sand
execute if score #zs room matches 4 run fill -10 201 -57 -9 201 -57 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 -56 -19 201 -55 minecraft:red_sand
execute if score #zs room matches 4 run fill -9 201 -56 -8 201 -55 minecraft:red_sand
execute if score #zs room matches 4 run fill -8 201 -54 -8 201 -50 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 -51 -19 201 -49 minecraft:red_sand
execute if score #zs room matches 4 run fill -9 201 -51 -9 201 -49 minecraft:red_sand
execute if score #zs room matches 4 run fill -18 201 -49 -18 201 -48 minecraft:red_sand
execute if score #zs room matches 4 run fill -10 201 -49 -10 201 -48 minecraft:red_sand
execute if score #zs room matches 4 run fill -17 201 -48 -16 201 -38 minecraft:red_sand
execute if score #zs room matches 4 run fill -12 201 -48 -11 201 -47 minecraft:red_sand
execute if score #zs room matches 4 run fill -15 201 -47 -13 201 -42 minecraft:red_sand
execute if score #zs room matches 4 run fill -18 201 -45 -18 201 -39 minecraft:red_sand
execute if score #zs room matches 4 run fill -12 201 -45 -12 201 -43 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 -44 -19 201 -40 minecraft:red_sand
execute if score #zs room matches 4 run fill -11 201 -44 -11 201 -43 minecraft:red_sand
execute if score #zs room matches 4 run fill -10 201 -43 -9 201 -43 minecraft:red_sand
execute if score #zs room matches 4 run fill -9 201 -42 -8 201 -42 minecraft:red_sand
execute if score #zs room matches 4 run fill -15 201 -41 -14 201 -41 minecraft:red_sand
execute if score #zs room matches 4 run fill -8 201 -41 -7 201 -41 minecraft:red_sand
execute if score #zs room matches 4 run fill -3 201 -41 -2 201 -31 minecraft:red_sand
execute if score #zs room matches 5 run fill -15 201 -40 -15 201 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill -7 201 -40 -7 201 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill -5 201 -40 -4 201 -38 minecraft:red_sand
execute if score #zs room matches 5 run fill -1 201 -40 -1 201 -31 minecraft:red_sand
execute if score #zs room matches 5 run fill -6 201 -38 -6 201 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill 0 201 -38 5 201 -32 minecraft:red_sand
execute if score #zs room matches 5 run fill -14 201 -37 -14 201 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill -8 201 -37 -8 201 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill 6 201 -37 7 201 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill -9 201 -36 -9 201 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill 6 201 -36 6 201 -29 minecraft:red_sand
execute if score #zs room matches 5 run fill -13 201 -35 -10 201 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill -5 201 -35 -4 201 -32 minecraft:red_sand
execute if score #zs room matches 5 run fill 0 201 -31 2 201 -31 minecraft:red_sand
execute if score #zs room matches 5 run fill 4 201 -31 5 201 -31 minecraft:red_sand
execute if score #zs room matches 5 run fill 0 201 -30 1 201 -30 minecraft:red_sand
execute if score #zs room matches 5 run fill 5 201 -30 5 201 -28 minecraft:red_sand
execute if score #zs room matches 5 run fill 1 201 -29 2 201 -29 minecraft:red_sand
execute if score #zs room matches 5 run fill 4 201 -29 4 201 -28 minecraft:red_sand
execute if score #zs room matches 5 run fill 3 201 -28 3 201 -28 minecraft:red_sand
execute if score #zs room matches 5 run fill -15 201 -58 -13 201 -57 minecraft:sandstone
execute if score #zs room matches 5 run fill -15 202 -58 -13 202 -57 minecraft:red_sand
execute if score #zs room matches 5 run fill -17 201 -57 -16 201 -56 minecraft:sandstone
execute if score #zs room matches 5 run fill -17 202 -57 -16 202 -56 minecraft:red_sand
execute if score #zs room matches 5 run fill -12 201 -57 -11 201 -56 minecraft:sandstone
execute if score #zs room matches 5 run fill -12 202 -57 -11 202 -56 minecraft:red_sand
execute if score #zs room matches 5 run fill -18 201 -56 -18 201 -50 minecraft:sandstone
execute if score #zs room matches 5 run fill -18 202 -56 -18 202 -50 minecraft:red_sand
execute if score #zs room matches 5 run fill -10 201 -56 -10 201 -53 minecraft:sandstone
execute if score #zs room matches 5 run fill -10 202 -56 -10 202 -53 minecraft:red_sand
execute if score #zs room matches 5 run fill -17 201 -55 -17 201 -55 minecraft:sandstone
execute if score #zs room matches 5 run fill -17 202 -55 -17 202 -55 minecraft:red_sand
execute if score #zs room matches 5 run fill -11 201 -55 -11 201 -55 minecraft:sandstone
execute if score #zs room matches 5 run fill -11 202 -55 -11 202 -55 minecraft:red_sand
execute if score #zs room matches 5 run fill -19 201 -54 -19 201 -52 minecraft:sandstone
execute if score #zs room matches 5 run fill -19 202 -54 -19 202 -52 minecraft:red_sand
execute if score #zs room matches 5 run fill -9 201 -54 -9 201 -52 minecraft:sandstone
execute if score #zs room matches 5 run fill -9 202 -54 -9 202 -52 minecraft:red_sand
execute if score #zs room matches 5 run fill -17 201 -51 -17 201 -49 minecraft:sandstone
execute if score #zs room matches 5 run fill -17 202 -51 -17 202 -49 minecraft:red_sand
execute if score #zs room matches 5 run fill -16 201 -50 -16 201 -49 minecraft:sandstone
execute if score #zs room matches 5 run fill -16 202 -50 -16 202 -49 minecraft:red_sand
execute if score #zs room matches 5 run fill -10 201 -50 -10 201 -50 minecraft:sandstone
execute if score #zs room matches 5 run fill -10 202 -50 -10 202 -50 minecraft:red_sand
execute if score #zs room matches 5 run fill -15 201 -49 -11 201 -49 minecraft:sandstone
execute if score #zs room matches 5 run fill -15 202 -49 -11 202 -49 minecraft:red_sand
execute if score #zs room matches 5 run fill -15 201 -48 -13 201 -48 minecraft:sandstone
execute if score #zs room matches 5 run fill -15 202 -48 -13 202 -48 minecraft:red_sand
execute if score #zs room matches 5 run fill -12 201 -42 -10 201 -38 minecraft:sandstone
execute if score #zs room matches 5 run fill -12 202 -42 -10 202 -38 minecraft:red_sand
execute if score #zs room matches 5 run fill -13 201 -41 -13 201 -38 minecraft:sandstone
execute if score #zs room matches 5 run fill -13 202 -41 -13 202 -38 minecraft:red_sand
execute if score #zs room matches 5 run fill -9 201 -41 -9 201 -37 minecraft:sandstone
execute if score #zs room matches 5 run fill -9 202 -41 -9 202 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill -14 201 -40 -14 201 -38 minecraft:sandstone
execute if score #zs room matches 5 run fill -14 202 -40 -14 202 -38 minecraft:red_sand
execute if score #zs room matches 5 run fill -8 201 -40 -8 201 -38 minecraft:sandstone
execute if score #zs room matches 5 run fill -8 202 -40 -8 202 -38 minecraft:red_sand
execute if score #zs room matches 5 run fill -11 201 -37 -10 201 -36 minecraft:sandstone
execute if score #zs room matches 5 run fill -11 202 -37 -10 202 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill -15 201 -56 -13 202 -50 minecraft:sandstone
execute if score #zs room matches 5 run fill -15 203 -56 -13 203 -50 minecraft:red_sand
execute if score #zs room matches 5 run fill -16 201 -55 -16 202 -51 minecraft:sandstone
execute if score #zs room matches 5 run fill -16 203 -55 -16 203 -51 minecraft:red_sand
execute if score #zs room matches 5 run fill -12 201 -55 -12 202 -52 minecraft:sandstone
execute if score #zs room matches 5 run fill -12 203 -55 -12 203 -52 minecraft:red_sand
execute if score #zs room matches 5 run fill -17 201 -54 -17 202 -52 minecraft:sandstone
execute if score #zs room matches 5 run fill -17 203 -54 -17 203 -52 minecraft:red_sand
execute if score #zs room matches 5 run fill -11 201 -54 -11 202 -53 minecraft:sandstone
execute if score #zs room matches 5 run fill -11 203 -54 -11 203 -53 minecraft:red_sand
execute if score #zs room matches 5 run fill 3 201 -31 3 206 -29 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 3 207 -31 3 207 -29 minecraft:red_sand
execute if score #zs room matches 5 run fill 2 201 -30 2 206 -30 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 2 207 -30 2 207 -30 minecraft:red_sand
execute if score #zs room matches 5 run fill 4 201 -30 4 206 -30 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 4 207 -30 4 207 -30 minecraft:red_sand
execute if score #zs room matches 5 run fill -11 201 -52 -10 207 -51 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -11 208 -52 -10 208 -51 minecraft:red_sand
execute if score #zs room matches 5 run fill -12 201 -51 -12 207 -50 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -12 208 -51 -12 208 -50 minecraft:red_sand
execute if score #zs room matches 5 run fill -11 201 -50 -11 207 -50 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -11 208 -50 -11 208 -50 minecraft:red_sand
execute if score #zs room matches 5 run fill 0 201 -39 2 207 -39 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 0 208 -39 2 208 -39 minecraft:red_sand
execute if score #zs room matches 5 run fill -13 201 -37 -13 207 -37 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -13 208 -37 -13 208 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill -5 201 -37 -4 207 -36 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -5 208 -37 -4 208 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill -12 201 -36 -12 207 -36 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -12 208 -36 -12 208 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill -2 201 -24 1 207 -23 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -2 208 -24 1 208 -23 minecraft:red_sand
execute if score #zs room matches 5 run fill -2 201 -22 -1 207 -22 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -2 208 -22 -1 208 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill 3 201 -39 3 207 -39 minecraft:terracotta
execute if score #zs room matches 5 run fill 3 208 -39 3 208 -39 minecraft:red_sand
execute if score #zs room matches 5 run fill -12 201 -37 -12 207 -37 minecraft:terracotta
execute if score #zs room matches 5 run fill -12 208 -37 -12 208 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill -13 201 -36 -13 207 -36 minecraft:terracotta
execute if score #zs room matches 5 run fill -13 208 -36 -13 208 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill 0 201 -22 1 207 -22 minecraft:terracotta
execute if score #zs room matches 5 run fill 0 208 -22 1 208 -22 minecraft:red_sand
execute if score #zs room matches 5 positioned -9 201 -25 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned 6 202 -34 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned -13 202 -46 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned -14 204 -56 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned 7 201 -26 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned -2 201 -53 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 5 positioned -7 201 -57 run function rlk:room/prop/sd_pots
execute if score #zs room matches 5 positioned -8 201 -48 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 5 positioned -10 203 -39 run function rlk:room/prop/sd_pots
execute if score #zs room matches 5 positioned -5 201 -27 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 5 positioned 5 201 -23 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned -1 202 -39 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -2 202 -31 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -2 202 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -7 201 -57 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -15 201 -26 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -19 201 -33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -3 202 -33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -14 203 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -2 202 -33 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -13 204 -51 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 9 201 -37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -15 204 -53 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 6 202 -32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -7 201 -32 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 11 201 -36 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -13 203 -39 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -10 203 -50 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -9 203 -52 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -15 202 -41 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 7 201 -36 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 run setblock -13 209 -36 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -12 209 -50 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -11 209 -52 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -5 209 -36 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -2 209 -22 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -1 209 -23 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 0 209 -39 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 0 209 -22 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 1 209 -39 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 1 209 -23 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 3 208 -30 minecraft:dead_bush keep
return 6
