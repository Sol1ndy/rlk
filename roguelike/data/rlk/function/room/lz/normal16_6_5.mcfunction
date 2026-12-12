# 구역 건설 (normal16_6, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill 0 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 -20 19 200 -1 minecraft:red_sand
execute if score #zs room matches 4 run fill 0 201 -20 0 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 19 201 -20 19 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 1 201 -1 18 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 5 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -7 200 -24 -4 200 -22 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill -13 200 -28 -9 200 -26 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -10 200 -33 -6 200 -32 minecraft:sand
execute if score #zs room matches 5 run fill 2 200 -19 6 200 -18 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 14 200 -10 17 200 -9 minecraft:sandstone
execute if score #zs room matches 5 run fill 13 200 -31 15 200 -29 minecraft:sandstone
execute if score #zs room matches 5 run fill -5 200 -31 -3 200 -28 minecraft:sand
execute if score #zs room matches 5 run fill 5 200 -27 8 200 -24 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -7 200 -35 -4 200 -33 minecraft:sandstone
execute if score #zs room matches 5 run fill -10 200 -32 -7 200 -31 minecraft:sand
execute if score #zs room matches 5 run fill -16 200 -48 -14 200 -47 minecraft:sandstone
execute if score #zs room matches 5 run fill -11 200 -28 -8 200 -27 minecraft:sandstone
execute if score #zs room matches 5 run fill -20 201 -54 -20 201 -54 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -20 209 -56 -20 210 -52 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -20 201 -51 -20 201 -46 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -20 206 -57 -20 209 -52 minecraft:sandstone
execute if score #zs room matches 5 run fill -20 208 -53 -20 210 -52 minecraft:terracotta
execute if score #zs room matches 5 run fill -1 206 -47 -1 207 -42 minecraft:sandstone
execute if score #zs room matches 5 run fill -1 209 -53 -1 210 -49 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -1 210 -47 -1 210 -46 minecraft:terracotta
execute if score #zs room matches 5 run fill -17 208 -60 -12 210 -60 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -7 209 -60 -5 210 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -9 201 -60 -8 201 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -19 204 -60 -14 207 -60 minecraft:terracotta
execute if score #zs room matches 5 run fill -4 205 -60 -4 205 -60 minecraft:red_sandstone
execute if score #zs room matches 5 run fill -15 201 -60 -15 203 -60 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -20 201 -26 -20 203 -21 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill -20 204 -27 -20 204 -22 minecraft:red_sandstone
execute if score #zs room matches 5 run fill -20 201 -37 -20 204 -36 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -20 204 -36 -20 205 -31 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -11 206 -21 -9 207 -21 minecraft:red_sandstone
execute if score #zs room matches 5 run fill -9 206 -21 -8 208 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -9 209 -21 -6 210 -21 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill -6 204 -21 -3 205 -21 minecraft:terracotta
execute if score #zs room matches 5 run fill -15 201 -21 -15 203 -21 minecraft:sandstone
execute if score #zs room matches 5 run fill 19 209 -33 19 210 -29 minecraft:terracotta
execute if score #zs room matches 5 run fill 19 207 -34 19 209 -32 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 19 201 -30 19 204 -30 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 19 205 -24 19 208 -21 minecraft:terracotta
execute if score #zs room matches 5 run fill 19 207 -35 19 210 -30 minecraft:terracotta
execute if score #zs room matches 5 run fill 14 205 -40 15 205 -40 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 11 208 -40 13 210 -40 minecraft:sandstone
execute if score #zs room matches 5 run fill 0 208 -7 0 210 -2 minecraft:sandstone
execute if score #zs room matches 5 run fill 0 201 -13 0 201 -8 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 19 201 -5 19 202 -5 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 19 201 -13 19 201 -10 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 19 203 -8 19 204 -8 minecraft:terracotta
execute if score #zs room matches 5 run fill 19 208 -8 19 209 -5 minecraft:sandstone
execute if score #zs room matches 5 run fill 2 202 -1 3 202 -1 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 8 209 -1 11 209 -1 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 13 201 -1 13 201 -1 minecraft:red_sandstone
execute if score #zs room matches 5 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -40 -1 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -9 201 -46 -9 201 -45 minecraft:red_sand
execute if score #zs room matches 5 run fill -11 201 -45 -10 201 -45 minecraft:red_sand
execute if score #zs room matches 5 run fill -8 201 -45 -7 201 -45 minecraft:red_sand
execute if score #zs room matches 5 run fill -12 201 -44 -11 201 -44 minecraft:red_sand
execute if score #zs room matches 5 run fill -7 201 -44 -6 201 -44 minecraft:red_sand
execute if score #zs room matches 5 run fill -17 201 -43 -12 201 -43 minecraft:red_sand
execute if score #zs room matches 6 run fill -6 201 -43 -6 201 -40 minecraft:red_sand
execute if score #zs room matches 6 run fill -18 201 -42 -16 201 -42 minecraft:red_sand
execute if score #zs room matches 6 run fill -14 201 -42 -12 201 -42 minecraft:red_sand
execute if score #zs room matches 6 run fill -5 201 -42 -5 201 -42 minecraft:red_sand
execute if score #zs room matches 6 run fill -19 201 -41 -18 201 -40 minecraft:red_sand
execute if score #zs room matches 6 run fill -12 201 -41 -12 201 -40 minecraft:red_sand
execute if score #zs room matches 6 run fill -11 201 -40 -11 201 -37 minecraft:red_sand
execute if score #zs room matches 6 run fill -7 201 -40 -7 201 -39 minecraft:red_sand
execute if score #zs room matches 6 run fill -19 201 -39 -19 201 -37 minecraft:red_sand
execute if score #zs room matches 6 run fill -10 201 -39 -8 201 -39 minecraft:red_sand
execute if score #zs room matches 6 run fill -18 201 -38 -18 201 -36 minecraft:red_sand
execute if score #zs room matches 6 run fill -12 201 -38 -12 201 -36 minecraft:red_sand
execute if score #zs room matches 6 run fill -9 201 -38 -9 201 -38 minecraft:red_sand
execute if score #zs room matches 6 run fill -17 201 -36 -16 201 -35 minecraft:red_sand
execute if score #zs room matches 6 run fill -14 201 -36 -13 201 -35 minecraft:red_sand
execute if score #zs room matches 6 run fill -15 201 -35 -15 201 -35 minecraft:red_sand
execute if score #zs room matches 6 run fill 2 201 -33 4 201 -33 minecraft:red_sand
execute if score #zs room matches 6 run fill 0 201 -32 3 201 -32 minecraft:red_sand
execute if score #zs room matches 6 run fill 5 201 -32 6 201 -32 minecraft:red_sand
execute if score #zs room matches 6 run fill -1 201 -31 2 201 -23 minecraft:red_sand
execute if score #zs room matches 6 run fill 6 201 -31 7 201 -28 minecraft:red_sand
execute if score #zs room matches 6 run fill -2 201 -30 -2 201 -24 minecraft:red_sand
execute if score #zs room matches 6 run fill 3 201 -30 3 201 -21 minecraft:red_sand
execute if score #zs room matches 6 run fill 5 201 -30 5 201 -28 minecraft:red_sand
execute if score #zs room matches 6 run fill 8 201 -30 8 201 -28 minecraft:red_sand
execute if score #zs room matches 6 run fill 4 201 -29 4 201 -21 minecraft:red_sand
execute if score #zs room matches 6 run fill 9 201 -28 9 201 -28 minecraft:red_sand
execute if score #zs room matches 6 run fill -3 201 -26 -3 201 -26 minecraft:red_sand
execute if score #zs room matches 6 run fill 0 201 -22 2 201 -22 minecraft:red_sand
execute if score #zs room matches 6 run fill 2 201 -21 2 201 -21 minecraft:red_sand
execute if score #zs room matches 6 run fill 9 201 -17 10 201 -2 minecraft:red_sand
execute if score #zs room matches 6 run fill 11 201 -16 12 201 -2 minecraft:red_sand
execute if score #zs room matches 6 run fill 13 201 -15 13 201 -2 minecraft:red_sand
execute if score #zs room matches 6 run fill 4 201 -13 8 201 -11 minecraft:red_sand
execute if score #zs room matches 6 run fill 5 201 -10 8 201 -9 minecraft:red_sand
execute if score #zs room matches 6 run fill 6 201 -8 8 201 -8 minecraft:red_sand
execute if score #zs room matches 6 run fill 8 201 -7 8 201 -5 minecraft:red_sand
execute if score #zs room matches 6 run fill 14 201 -4 16 201 -3 minecraft:red_sand
execute if score #zs room matches 6 run fill 14 201 -2 15 201 -2 minecraft:red_sand
execute if score #zs room matches 6 run fill -10 201 -44 -8 201 -40 minecraft:sandstone
execute if score #zs room matches 6 run fill -10 202 -44 -8 202 -40 minecraft:red_sand
execute if score #zs room matches 6 run fill -11 201 -43 -11 201 -41 minecraft:sandstone
execute if score #zs room matches 6 run fill -11 202 -43 -11 202 -41 minecraft:red_sand
execute if score #zs room matches 6 run fill -7 201 -43 -7 201 -41 minecraft:sandstone
execute if score #zs room matches 6 run fill -7 202 -43 -7 202 -41 minecraft:red_sand
execute if score #zs room matches 6 run fill -15 201 -42 -15 201 -36 minecraft:sandstone
execute if score #zs room matches 6 run fill -15 202 -42 -15 202 -36 minecraft:red_sand
execute if score #zs room matches 6 run fill -17 201 -41 -16 201 -37 minecraft:sandstone
execute if score #zs room matches 6 run fill -17 202 -41 -16 202 -37 minecraft:red_sand
execute if score #zs room matches 6 run fill -14 201 -41 -13 201 -37 minecraft:sandstone
execute if score #zs room matches 6 run fill -14 202 -41 -13 202 -37 minecraft:red_sand
execute if score #zs room matches 6 run fill -18 201 -39 -18 201 -39 minecraft:sandstone
execute if score #zs room matches 6 run fill -18 202 -39 -18 202 -39 minecraft:red_sand
execute if score #zs room matches 6 run fill -12 201 -39 -12 201 -39 minecraft:sandstone
execute if score #zs room matches 6 run fill -12 202 -39 -12 202 -39 minecraft:red_sand
execute if score #zs room matches 6 run fill -4 201 -51 -2 205 -46 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill -4 206 -51 -2 206 -46 minecraft:red_sand
execute if score #zs room matches 6 run fill 2 201 -39 2 205 -39 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 2 206 -39 2 206 -39 minecraft:red_sand
execute if score #zs room matches 6 run fill 3 201 -38 4 205 -37 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 3 206 -38 4 206 -37 minecraft:red_sand
execute if score #zs room matches 6 run fill 3 201 -39 4 205 -39 minecraft:terracotta
execute if score #zs room matches 6 run fill 3 206 -39 4 206 -39 minecraft:red_sand
execute if score #zs room matches 6 run fill 2 201 -38 2 205 -37 minecraft:terracotta
execute if score #zs room matches 6 run fill 2 206 -38 2 206 -37 minecraft:red_sand
execute if score #zs room matches 6 run fill 4 201 -32 4 206 -30 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 4 207 -32 4 207 -30 minecraft:red_sand
execute if score #zs room matches 6 run fill 3 201 -31 3 206 -31 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 3 207 -31 3 207 -31 minecraft:red_sand
execute if score #zs room matches 6 run fill 5 201 -31 5 206 -31 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 5 207 -31 5 207 -31 minecraft:red_sand
execute if score #zs room matches 6 run fill 6 201 -4 8 206 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 6 207 -4 8 207 -2 minecraft:red_sand
execute if score #zs room matches 6 run fill 5 201 -4 5 206 -2 minecraft:terracotta
execute if score #zs room matches 6 run fill 5 207 -4 5 207 -2 minecraft:red_sand
execute if score #zs room matches 6 run fill -13 201 -51 -13 207 -51 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill -13 208 -51 -13 208 -51 minecraft:red_sand
execute if score #zs room matches 6 run fill -12 201 -50 -12 207 -50 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill -12 208 -50 -12 208 -50 minecraft:red_sand
execute if score #zs room matches 6 run fill -15 201 -45 -14 207 -44 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill -15 208 -45 -14 208 -44 minecraft:red_sand
execute if score #zs room matches 6 run fill 5 201 -6 6 207 -5 minecraft:smooth_red_sandstone
execute if score #zs room matches 6 run fill 5 208 -6 6 208 -5 minecraft:red_sand
execute if score #zs room matches 6 run fill -14 201 -50 -13 207 -50 minecraft:terracotta
execute if score #zs room matches 6 run fill -14 208 -50 -13 208 -50 minecraft:red_sand
execute if score #zs room matches 6 run fill -13 201 -49 -13 207 -49 minecraft:terracotta
execute if score #zs room matches 6 run fill -13 208 -49 -13 208 -49 minecraft:red_sand
execute if score #zs room matches 6 positioned -2 201 -34 run function rlk:room/prop/sd_rock
execute if score #zs room matches 6 positioned -17 202 -36 run function rlk:room/prop/sd_rock
execute if score #zs room matches 6 positioned 6 201 -16 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 6 positioned 11 201 -23 run function rlk:room/prop/sd_palm
execute if score #zs room matches 6 positioned 8 201 -24 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 6 positioned -3 201 -23 run function rlk:room/prop/sd_rock
execute if score #zs room matches 6 positioned 7 202 -13 run function rlk:room/prop/sd_pots
execute if score #zs room matches 6 positioned -19 201 -35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -13 202 -36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -19 201 -57 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -9 201 -29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -6 201 -25 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned -19 201 -32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 7 202 -31 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -10 201 -59 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned -6 201 -38 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 8 201 -39 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 9 201 -20 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 17 201 -29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -19 201 -51 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -7 201 -55 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 12 201 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 10 201 -27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -11 201 -36 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned -18 201 -53 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -11 202 -37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -18 201 -56 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 3 202 -23 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 14 201 -30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 run setblock -4 207 -51 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock -3 207 -50 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock -2 207 -49 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 3 207 -39 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 3 207 -38 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 4 207 -37 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 4 208 -32 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 4 208 -31 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 5 208 -4 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 7 208 -2 minecraft:dead_bush keep
return 7
