# 구역 건설 (normal0_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -40 -1 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -21 -1 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -39 -1 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 0 201 -40 18 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 0 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 0 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 5 200 -5 9 200 -3 minecraft:sand
execute if score #zs room matches 1 run fill 1 200 -16 4 200 -13 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 12 200 -29 13 200 -28 minecraft:sandstone
execute if score #zs room matches 1 run fill -7 200 -35 -6 200 -34 minecraft:sandstone
execute if score #zs room matches 1 run fill 13 200 -24 15 200 -22 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 2 200 -32 3 200 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill 6 200 -4 7 200 -2 minecraft:sand
execute if score #zs room matches 1 run fill 2 200 -14 6 200 -12 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 4 200 -22 6 200 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 202 -40 -20 204 -37 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 201 -39 -20 203 -35 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 208 -37 -20 208 -33 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -13 201 -40 -9 204 -40 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -17 207 -40 -13 208 -40 minecraft:sandstone
execute if score #zs room matches 1 run fill -17 205 -40 -17 206 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -16 208 -40 -12 210 -40 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -11 209 -21 -9 210 -21 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -18 209 -21 -16 210 -21 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -8 210 -21 -3 210 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill -18 206 -21 -15 207 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 19 201 -27 19 203 -25 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 19 207 -29 19 210 -28 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 19 210 -36 19 210 -34 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 19 210 -40 19 210 -35 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 19 201 -29 19 204 -25 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 11 201 -40 11 202 -40 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 14 203 -40 17 206 -40 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 12 207 -40 14 208 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 18 205 -40 18 206 -40 minecraft:sandstone
execute if score #zs room matches 1 run fill 13 203 -40 14 204 -40 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 5 206 -40 5 209 -40 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 0 205 -19 0 208 -18 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 0 209 -10 0 210 -7 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 205 -8 0 206 -3 minecraft:terracotta
execute if score #zs room matches 1 run fill 0 205 -10 0 205 -10 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 0 202 -15 0 202 -10 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 19 208 -18 19 210 -16 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 19 205 -9 19 208 -8 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 205 -7 19 205 -2 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 19 204 -11 19 204 -11 minecraft:terracotta
execute if score #zs room matches 1 run fill 19 209 -8 19 210 -7 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 12 208 -1 12 209 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill 14 209 -1 19 209 -1 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 4 207 -1 8 208 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 6 207 -1 10 207 -1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 10 202 -1 13 205 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 11 209 -1 16 210 -1 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 -40 -1 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 -39 -1 210 -22 minecraft:air
execute if score #zs room matches 1 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 0 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 0 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 1 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 1 run fill 7 201 -39 8 201 -39 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 -39 13 201 -39 minecraft:red_sand
execute if score #zs room matches 1 run fill 7 201 -38 7 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill 13 201 -38 13 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 -35 12 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 -33 -12 201 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 -32 -11 201 -24 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 -31 -13 201 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 -31 -10 201 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 -25 -12 201 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 -24 -19 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 -23 -18 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 -10 12 201 -10 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 -9 2 201 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 -9 12 201 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 -7 1 201 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 -7 11 201 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 -6 3 201 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 -39 11 201 -36 minecraft:sandstone
execute if score #zs room matches 1 run fill 9 202 -39 11 202 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 -38 8 201 -36 minecraft:sandstone
execute if score #zs room matches 1 run fill 8 202 -38 8 202 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 -38 12 201 -36 minecraft:sandstone
execute if score #zs room matches 1 run fill 12 202 -38 12 202 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 -30 -12 201 -29 minecraft:sandstone
execute if score #zs room matches 1 run fill -19 202 -30 -12 202 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 -28 -17 201 -25 minecraft:sandstone
execute if score #zs room matches 1 run fill -19 202 -28 -17 202 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill -14 201 -28 -12 201 -26 minecraft:sandstone
execute if score #zs room matches 1 run fill -14 202 -28 -12 202 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 -26 -15 201 -25 minecraft:sandstone
execute if score #zs room matches 1 run fill -16 202 -26 -15 202 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill -14 201 -25 -13 201 -25 minecraft:sandstone
execute if score #zs room matches 1 run fill -14 202 -25 -13 202 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 -24 -18 201 -24 minecraft:sandstone
execute if score #zs room matches 1 run fill -18 202 -24 -18 202 -24 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 -9 11 201 -8 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 202 -9 11 202 -8 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 -7 3 201 -7 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 202 -7 3 202 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 -37 4 207 -37 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 3 208 -37 4 208 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 -28 -16 207 -27 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -16 208 -28 -16 208 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 -24 -12 207 -23 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -17 208 -24 -12 208 -23 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 -22 -16 207 -22 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -17 208 -22 -16 208 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 -36 4 207 -36 minecraft:terracotta
execute if score #zs room matches 1 run fill 3 208 -36 4 208 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 -28 -15 207 -27 minecraft:terracotta
execute if score #zs room matches 1 run fill -15 208 -28 -15 208 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 -22 -12 207 -22 minecraft:terracotta
execute if score #zs room matches 1 run fill -15 208 -22 -12 208 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 186 -40 0 199 -35 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 186 -30 0 199 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 186 -18 7 199 -12 minecraft:sandstone
execute if score #zs room matches 1 run fill 9 186 -18 19 199 -12 minecraft:sandstone
execute if score #zs room matches 1 run fill -11 186 -39 -1 186 -36 minecraft:sandstone
execute if score #zs room matches 1 run fill -11 187 -39 -1 188 -36 minecraft:sand
execute if score #zs room matches 1 run fill -11 189 -39 -1 201 -36 minecraft:air
execute if score #zs room matches 1 run fill -7 186 -29 -1 186 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill -7 187 -29 -1 188 -22 minecraft:sand
execute if score #zs room matches 1 run fill -7 189 -29 -1 201 -22 minecraft:air
execute if score #zs room matches 1 run fill 1 186 -17 6 186 -13 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 187 -17 6 188 -13 minecraft:sand
execute if score #zs room matches 1 run fill 1 189 -17 6 201 -13 minecraft:air
execute if score #zs room matches 1 run fill 10 186 -17 18 186 -13 minecraft:sandstone
execute if score #zs room matches 1 run fill 10 187 -17 18 188 -13 minecraft:sand
execute if score #zs room matches 2 run fill 10 189 -17 18 201 -13 minecraft:air
execute if score #zs room matches 3 positioned -5 201 -33 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 4 positioned 13 201 -9 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned 11 202 -35 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned 10 201 -23 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned 5 201 -21 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 8 positioned -9 201 -30 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned 12 201 -18 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 10 positioned 2 201 -33 run function rlk:room/prop/sd_palm
execute if score #zs room matches 11 positioned 12 201 -12 run function rlk:room/prop/sd_pots
execute if score #zs room matches 11 positioned 7 201 -23 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 11 positioned -13 203 -25 run function rlk:room/prop/sd_bush
execute if score #zs room matches 11 positioned -11 202 -31 run function rlk:room/prop/sd_bush
execute if score #zs room matches 11 positioned -8 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 11 positioned 2 201 -26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 11 positioned 15 201 -8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 11 positioned 6 201 -15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 11 positioned 8 202 -7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 11 positioned 8 201 -24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 11 positioned 7 202 -36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 11 positioned 1 201 -10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 11 positioned -16 203 -25 run function rlk:room/prop/sd_bush
execute if score #zs room matches 11 positioned -11 201 -39 run function rlk:room/prop/sd_bush
execute if score #zs room matches 11 positioned 1 201 -25 run function rlk:room/prop/sd_bush
execute if score #zs room matches 11 positioned 18 201 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 11 positioned 14 201 -17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 11 positioned -4 201 -29 run function rlk:room/prop/sd_bush
execute if score #zs room matches 11 positioned 7 201 -27 run function rlk:room/prop/sd_bush
execute if score #zs room matches 11 positioned 18 201 -32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 11 positioned 3 201 -21 run function rlk:room/prop/sd_dry
execute if score #zs room matches 11 positioned 18 201 -2 run function rlk:room/prop/sd_bush
execute if score #zs room matches 11 positioned 10 201 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 11 run setblock -17 209 -22 minecraft:dead_bush keep
execute if score #zs room matches 11 run setblock -15 209 -28 minecraft:dead_bush keep
execute if score #zs room matches 11 run setblock -14 209 -22 minecraft:dead_bush keep
execute if score #zs room matches 11 run setblock -13 209 -23 minecraft:dead_bush keep
return 12
