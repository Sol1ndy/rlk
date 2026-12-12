# 구역 건설 (normal11_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 -60 19 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -60 18 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -59 18 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 18 209 -41 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -40 18 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -40 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 6 200 -45 10 200 -44 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 7 200 -32 10 200 -30 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 10 200 -40 13 200 -37 minecraft:sand
execute if score #zs room matches 1 run fill 9 200 -51 13 200 -49 minecraft:sandstone
execute if score #zs room matches 1 run fill 4 200 -46 5 200 -45 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 7 200 -36 11 200 -34 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 13 200 -28 14 200 -27 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 15 200 -26 17 200 -25 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 0 205 -44 0 208 -43 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 207 -47 0 207 -47 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 0 208 -58 0 209 -53 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 0 201 -53 0 202 -53 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 0 209 -46 0 210 -43 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 19 208 -53 19 208 -49 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 19 203 -56 19 205 -54 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 19 206 -56 19 208 -53 minecraft:terracotta
execute if score #zs room matches 1 run fill 19 207 -57 19 208 -52 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 6 210 -60 11 210 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 13 208 -60 18 210 -60 minecraft:terracotta
execute if score #zs room matches 1 run fill 11 204 -60 13 205 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 8 201 -60 12 201 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 9 205 -60 10 206 -60 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 201 -26 0 202 -22 minecraft:terracotta
execute if score #zs room matches 1 run fill 0 206 -31 0 207 -30 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 0 204 -38 0 205 -36 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 0 203 -33 0 204 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 201 -37 0 201 -35 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 0 207 -35 0 209 -30 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 209 -31 19 210 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 209 -40 19 209 -36 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 19 201 -35 19 201 -35 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 19 201 -38 19 203 -37 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 19 205 -35 19 205 -31 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 0 204 -3 0 205 -1 minecraft:terracotta
execute if score #zs room matches 1 run fill 0 210 -13 0 210 -10 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 0 205 -4 0 207 -2 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 19 208 -20 19 208 -17 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 19 203 -15 19 204 -10 minecraft:terracotta
execute if score #zs room matches 1 run fill 19 203 -20 19 204 -18 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 10 207 -1 13 209 -1 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 9 210 -1 14 210 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 8 210 -1 12 210 -1 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 7 203 -1 7 203 -1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 -59 18 210 -41 minecraft:air
execute if score #zs room matches 1 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 -40 18 210 -21 minecraft:air
execute if score #zs room matches 1 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 1 run fill 17 201 -59 18 201 -51 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 -31 3 201 -30 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 -30 5 201 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 -28 5 201 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 -25 8 201 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 -24 9 201 -24 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 -23 9 201 -20 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 -20 4 201 -19 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 -20 8 201 -19 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 -19 7 201 -19 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 -9 9 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 -9 12 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 7 201 -8 7 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 13 201 -8 13 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 -7 6 201 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 -7 11 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 14 201 -7 14 201 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 -29 3 201 -27 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 202 -29 3 202 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 -28 4 201 -27 minecraft:sandstone
execute if score #zs room matches 1 run fill 4 202 -28 4 202 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 -26 2 201 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 202 -26 2 202 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 -25 5 201 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill 5 202 -25 5 202 -20 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 -24 4 201 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 202 -24 4 202 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 -24 7 201 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill 6 202 -24 7 202 -20 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 -23 8 201 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill 8 202 -23 8 202 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 18 201 -10 18 205 -5 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 18 206 -10 18 206 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 16 201 -8 17 205 -5 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 16 206 -8 17 206 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 16 201 -10 17 205 -9 minecraft:terracotta
execute if score #zs room matches 1 run fill 16 206 -10 17 206 -9 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 -8 11 206 -8 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 10 207 -8 11 207 -8 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 -9 11 206 -9 minecraft:terracotta
execute if score #zs room matches 1 run fill 10 207 -9 11 207 -9 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 -26 4 207 -25 minecraft:terracotta
execute if score #zs room matches 1 run fill 3 208 -26 4 208 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 186 -60 6 199 -52 minecraft:sandstone
execute if score #zs room matches 1 run fill 11 186 -60 15 199 -55 minecraft:sandstone
execute if score #zs room matches 1 run fill 11 186 -53 15 199 -49 minecraft:sandstone
execute if score #zs room matches 1 run fill 2 186 -50 6 199 -40 minecraft:sandstone
execute if score #zs room matches 1 run fill 11 186 -47 15 199 -40 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 186 -59 5 186 -53 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 187 -59 5 188 -53 minecraft:sand
execute if score #zs room matches 1 run fill 3 189 -59 5 201 -53 minecraft:air
execute if score #zs room matches 1 run fill 12 186 -59 14 186 -56 minecraft:sandstone
execute if score #zs room matches 1 run fill 12 187 -59 14 188 -56 minecraft:sand
execute if score #zs room matches 1 run fill 12 189 -59 14 201 -56 minecraft:air
execute if score #zs room matches 1 run fill 12 186 -52 14 186 -50 minecraft:sandstone
execute if score #zs room matches 1 run fill 12 187 -52 14 188 -50 minecraft:sand
execute if score #zs room matches 1 run fill 12 189 -52 14 201 -50 minecraft:air
execute if score #zs room matches 1 run fill 3 186 -49 5 186 -41 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 187 -49 5 188 -41 minecraft:sand
execute if score #zs room matches 1 run fill 3 189 -49 5 201 -41 minecraft:air
execute if score #zs room matches 1 run fill 12 186 -46 14 186 -41 minecraft:sandstone
execute if score #zs room matches 1 run fill 12 187 -46 14 188 -41 minecraft:sand
execute if score #zs room matches 2 run fill 12 189 -46 14 201 -41 minecraft:air
execute if score #zs room matches 3 positioned 6 203 -23 run function rlk:room/prop/sd_pots
execute if score #zs room matches 4 positioned 8 201 -41 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 5 positioned 16 201 -33 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned 9 201 -14 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 7 positioned 8 201 -44 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned 15 201 -24 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 8 positioned 6 201 -51 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 8 positioned 17 201 -16 run function rlk:room/prop/sd_rock
execute if score #zs room matches 8 positioned 5 201 -36 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 8 positioned 5 201 -2 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned 12 201 -19 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 8 positioned 13 201 -40 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 8 positioned 17 201 -44 run function rlk:room/prop/sd_rock
execute if score #zs room matches 8 positioned 11 201 -53 run function rlk:room/prop/sd_pots
execute if score #zs room matches 8 positioned 2 201 -45 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 8 201 -45 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 9 201 -41 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 10 201 -14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 9 201 -33 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 4 201 -54 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 12 201 -58 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 4 201 -41 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 8 201 -32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 9 201 -51 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 14 201 -11 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 12 201 -53 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 6 202 -19 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 18 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 15 201 -50 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 8 202 -8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 14 201 -48 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 13 201 -38 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 12 201 -13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 11 201 -36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 run setblock 4 209 -26 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 16 207 -10 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 16 207 -8 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 16 207 -5 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 17 207 -9 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 18 207 -10 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 18 207 -6 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 18 207 -5 minecraft:dead_bush keep
return 9
