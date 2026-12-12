# 구역 건설 (levelup10_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -40 -1 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -21 -1 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -39 -1 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 -60 19 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -60 18 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -59 18 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 18 209 -41 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 0 201 -21 18 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 0 201 -40 18 208 -22 minecraft:air
execute if score #zs room matches 1 run fill 0 209 -40 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 4 200 -42 6 200 -39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 6 200 -26 8 200 -25 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -18 200 -35 -15 200 -34 minecraft:sandstone
execute if score #zs room matches 1 run fill 7 200 -40 10 200 -39 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 200 -39 -4 200 -36 minecraft:sandstone
execute if score #zs room matches 1 run fill 11 200 -33 13 200 -30 minecraft:sandstone
execute if score #zs room matches 1 run fill -7 200 -28 -6 200 -26 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 6 200 -35 7 200 -33 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 202 -27 -20 205 -24 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -20 201 -22 -20 202 -22 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -20 210 -34 -20 210 -34 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -20 201 -26 -20 201 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 202 -28 -20 203 -26 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -16 201 -40 -15 201 -40 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -12 206 -40 -10 207 -40 minecraft:sandstone
execute if score #zs room matches 1 run fill -7 207 -40 -3 209 -40 minecraft:sandstone
execute if score #zs room matches 1 run fill -19 202 -40 -18 202 -40 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -19 201 -40 -18 202 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -19 209 -40 -17 210 -40 minecraft:terracotta
execute if score #zs room matches 1 run fill -7 201 -21 -6 202 -21 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -1 205 -21 -1 206 -21 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -15 202 -21 -15 204 -21 minecraft:terracotta
execute if score #zs room matches 1 run fill -12 210 -21 -10 210 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill -10 205 -21 -8 207 -21 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -13 206 -21 -11 207 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 210 -48 0 210 -45 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 0 210 -49 0 210 -47 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 0 205 -42 0 206 -42 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 0 202 -46 0 202 -43 minecraft:terracotta
execute if score #zs room matches 1 run fill 0 205 -43 0 207 -43 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 0 201 -56 0 204 -51 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 19 204 -43 19 205 -42 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 19 204 -48 19 206 -43 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 201 -48 19 201 -43 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 19 210 -48 19 210 -44 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 11 203 -60 15 203 -60 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 201 -60 5 203 -60 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 9 201 -60 9 204 -60 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 19 207 -29 19 209 -25 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 19 209 -33 19 210 -28 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 208 -28 19 210 -27 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 7 206 -21 9 207 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 204 -21 8 207 -21 minecraft:terracotta
execute if score #zs room matches 1 run fill 7 201 -21 9 203 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 17 202 -21 19 204 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 -40 -1 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 -39 -1 210 -22 minecraft:air
execute if score #zs room matches 1 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 -59 18 210 -41 minecraft:air
execute if score #zs room matches 1 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 0 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 0 210 -40 18 210 -22 minecraft:air
execute if score #zs room matches 1 run fill 1 201 -56 3 201 -55 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 -54 1 201 -54 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 -54 3 201 -54 minecraft:red_sand
execute if score #zs room matches 1 run fill 13 201 -54 13 201 -45 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 -51 8 201 -51 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 -51 12 201 -50 minecraft:red_sand
execute if score #zs room matches 1 run fill 7 201 -50 8 201 -49 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 -50 10 201 -46 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 -49 6 201 -48 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 -49 9 201 -47 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 -48 5 201 -48 minecraft:red_sand
execute if score #zs room matches 1 run fill 7 201 -48 7 201 -48 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 -47 12 201 -45 minecraft:red_sand
execute if score #zs room matches 1 run fill 15 201 -35 18 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill 15 201 -34 15 201 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 -29 -11 201 -28 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 -28 -17 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -14 201 -28 -13 201 -28 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 -27 -14 201 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 -27 -11 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 -26 -15 201 -24 minecraft:red_sand
execute if score #zs room matches 1 run fill 16 201 -26 16 201 -23 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 -23 -16 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill 17 201 -23 18 201 -23 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 -22 -15 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 -54 2 201 -49 minecraft:sandstone
execute if score #zs room matches 1 run fill 2 202 -54 2 202 -49 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 -53 1 201 -49 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 202 -53 1 202 -49 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 -53 3 201 -49 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 202 -53 3 202 -49 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 -53 12 201 -52 minecraft:sandstone
execute if score #zs room matches 1 run fill 12 202 -53 12 202 -52 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 -51 5 201 -49 minecraft:sandstone
execute if score #zs room matches 1 run fill 4 202 -51 5 202 -49 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 -50 6 201 -50 minecraft:sandstone
execute if score #zs room matches 1 run fill 6 202 -50 6 202 -50 minecraft:red_sand
execute if score #zs room matches 1 run fill 16 201 -34 18 201 -33 minecraft:sandstone
execute if score #zs room matches 1 run fill 16 202 -34 18 202 -33 minecraft:red_sand
execute if score #zs room matches 1 run fill 16 201 -32 16 201 -27 minecraft:sandstone
execute if score #zs room matches 1 run fill 16 202 -32 16 202 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill 17 201 -26 17 201 -24 minecraft:sandstone
execute if score #zs room matches 1 run fill 17 202 -26 17 202 -24 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 -25 -12 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill -12 202 -25 -12 202 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill 18 201 -25 18 201 -24 minecraft:sandstone
execute if score #zs room matches 1 run fill 18 202 -25 18 202 -24 minecraft:red_sand
execute if score #zs room matches 1 run fill -14 201 -24 -13 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill -14 202 -24 -13 202 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 -23 -15 201 -23 minecraft:sandstone
execute if score #zs room matches 1 run fill -15 202 -23 -15 202 -23 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 -54 12 201 -54 minecraft:terracotta
execute if score #zs room matches 1 run fill 12 202 -54 12 202 -54 minecraft:red_sand
execute if score #zs room matches 1 run fill 17 201 -32 18 202 -27 minecraft:sandstone
execute if score #zs room matches 1 run fill 17 203 -32 18 203 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill 18 201 -26 18 202 -26 minecraft:sandstone
execute if score #zs room matches 1 run fill 18 203 -26 18 203 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 -54 5 202 -52 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 4 203 -54 5 203 -52 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 -52 11 202 -52 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 6 203 -52 11 203 -52 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 -55 11 202 -55 minecraft:terracotta
execute if score #zs room matches 1 run fill 4 203 -55 11 203 -55 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 -54 11 202 -53 minecraft:terracotta
execute if score #zs room matches 1 run fill 6 203 -54 11 203 -53 minecraft:red_sand
execute if score #zs room matches 1 run fill 13 201 -36 14 205 -36 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 13 206 -36 14 206 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill 13 201 -37 14 205 -37 minecraft:terracotta
execute if score #zs room matches 1 run fill 13 206 -37 14 206 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 -59 10 207 -59 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 5 208 -59 10 208 -59 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 -49 12 207 -49 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 11 208 -49 12 208 -49 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 -48 12 207 -48 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 12 208 -48 12 208 -48 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 -38 5 207 -37 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 5 208 -38 5 208 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 -37 4 207 -37 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 4 208 -37 4 208 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 -37 6 207 -37 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 6 208 -37 6 208 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 -27 -12 207 -26 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -12 208 -27 -12 208 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill -14 201 -26 -13 207 -25 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -14 208 -26 -13 208 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 -48 11 207 -48 minecraft:terracotta
execute if score #zs room matches 1 run fill 11 208 -48 11 208 -48 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 -36 5 207 -36 minecraft:terracotta
execute if score #zs room matches 1 run fill 5 208 -36 5 208 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 -27 -13 207 -27 minecraft:terracotta
execute if score #zs room matches 1 run fill -13 208 -27 -13 208 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 186 -40 0 199 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill -9 186 -32 -3 199 -28 minecraft:sandstone
execute if score #zs room matches 1 run fill -9 186 -26 -3 199 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 186 -39 -1 186 -32 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 187 -39 -1 188 -32 minecraft:sand
execute if score #zs room matches 1 run fill -8 189 -39 -1 201 -32 minecraft:air
execute if score #zs room matches 1 run fill -8 186 -31 -4 186 -29 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 187 -31 -4 188 -29 minecraft:sand
execute if score #zs room matches 1 run fill -8 189 -31 -4 201 -29 minecraft:air
execute if score #zs room matches 1 run fill -8 186 -25 -4 186 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 187 -25 -4 188 -22 minecraft:sand
execute if score #zs room matches 2 run fill -8 189 -25 -4 201 -22 minecraft:air
execute if score #zs room matches 3 positioned 0 201 -27 run function rlk:room/prop/sd_palm
execute if score #zs room matches 4 positioned 13 201 -40 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned -17 201 -33 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 6 positioned 1 201 -47 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned 4 201 -47 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned -3 201 -31 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned -12 201 -32 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 8 positioned 10 201 -39 run function rlk:room/prop/sd_rock
execute if score #zs room matches 8 positioned 0 201 -37 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned 4 201 -30 run function rlk:room/prop/sd_rock
execute if score #zs room matches 8 positioned 10 204 -52 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned 8 201 -43 run function rlk:room/prop/sd_rock
execute if score #zs room matches 8 positioned 18 201 -53 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 15 201 -57 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 5 204 -54 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -16 202 -25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -17 201 -29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 4 203 -49 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 5 201 -35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 17 201 -58 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 16 202 -35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -19 202 -22 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 17 202 -23 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 10 201 -23 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -19 201 -30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 18 201 -49 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 0 201 -30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -17 201 -38 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 17 201 -55 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 run setblock -14 209 -25 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -13 209 -27 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -13 209 -25 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -12 209 -27 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -12 209 -26 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 4 209 -37 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 5 209 -36 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 6 209 -59 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 9 209 -59 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 10 209 -59 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 14 207 -37 minecraft:dead_bush keep
return 9
