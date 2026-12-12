# 구역 건설 (levelup2_4, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 -60 -40 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -60 -21 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -59 -21 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -59 -21 209 -41 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -40 -22 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -40 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 201 -60 -2 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 201 -41 -2 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 1 run fill -20 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -31 200 -49 -30 200 -46 minecraft:sandstone
execute if score #zs room matches 1 run fill -23 200 -21 -22 200 -19 minecraft:sandstone
execute if score #zs room matches 1 run fill -31 200 -20 -28 200 -19 minecraft:sandstone
execute if score #zs room matches 1 run fill -3 200 -46 -2 200 -43 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -29 200 -59 -25 200 -57 minecraft:sandstone
execute if score #zs room matches 1 run fill -33 200 -54 -32 200 -53 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -37 200 -57 -36 200 -55 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -24 200 -12 -22 200 -9 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -25 200 -34 -24 200 -33 minecraft:sand
execute if score #zs room matches 1 run fill -34 200 -3 -30 200 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 208 -59 -40 209 -57 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -40 201 -47 -40 201 -47 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -40 208 -53 -40 210 -51 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -25 201 -60 -25 203 -60 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -37 206 -60 -35 209 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -28 208 -60 -24 208 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -40 209 -35 -40 210 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 209 -29 -40 210 -26 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -40 202 -34 -40 205 -34 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -40 201 -39 -40 202 -34 minecraft:terracotta
execute if score #zs room matches 1 run fill -40 209 -28 -40 210 -26 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 202 -25 -21 204 -25 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -21 209 -36 -21 210 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 204 -18 -40 207 -16 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -40 203 -18 -40 205 -15 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 201 -16 -21 201 -15 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -21 201 -9 -21 201 -6 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -21 203 -18 -21 205 -18 minecraft:terracotta
execute if score #zs room matches 1 run fill -21 207 -11 -21 207 -8 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -21 201 -10 -21 203 -10 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -38 204 -1 -38 204 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -26 202 -1 -23 205 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -31 209 -1 -29 210 -1 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -26 201 -1 -22 204 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -24 201 -1 -23 201 -1 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -28 205 -1 -26 205 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill -1 206 -49 -1 208 -46 minecraft:terracotta
execute if score #zs room matches 1 run fill -1 203 -43 -1 205 -41 minecraft:sandstone
execute if score #zs room matches 1 run fill -1 207 -49 -1 207 -47 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -1 201 -48 -1 203 -43 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -8 204 -60 -4 205 -60 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -11 205 -60 -7 206 -60 minecraft:sandstone
execute if score #zs room matches 1 run fill -10 204 -60 -5 206 -60 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -13 205 -60 -13 207 -60 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -13 205 -60 -12 207 -60 minecraft:terracotta
execute if score #zs room matches 1 run fill -15 201 -60 -10 201 -60 minecraft:terracotta
execute if score #zs room matches 1 run fill -20 206 -41 -15 206 -41 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -16 201 -41 -13 204 -41 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -12 201 -41 -12 201 -41 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -7 204 -41 -5 206 -41 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -59 -21 210 -41 minecraft:air
execute if score #zs room matches 1 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -40 -22 210 -21 minecraft:air
execute if score #zs room matches 1 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 1 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -20 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -20 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -20 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 1 run fill -18 201 -59 -18 201 -57 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 -59 -12 201 -57 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 -57 -13 201 -57 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 -54 -35 201 -53 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 -52 -35 201 -46 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 -52 -10 201 -51 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 -51 -11 201 -47 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 -51 -8 201 -51 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 -50 -9 201 -45 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 -46 -12 201 -46 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 -45 -33 201 -45 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 -45 -10 201 -45 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 -44 -33 201 -43 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 -44 -10 201 -44 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 -43 -34 201 -42 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 -42 -39 201 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 -42 -35 201 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill -38 201 -41 -36 201 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 -30 -33 201 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 -29 -31 201 -28 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 -28 -34 201 -24 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 -28 -30 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -31 201 -27 -31 201 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill -29 201 -26 -29 201 -24 minecraft:red_sand
execute if score #zs room matches 1 run fill -38 201 -23 -35 201 -23 minecraft:red_sand
execute if score #zs room matches 1 run fill -31 201 -23 -31 201 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -38 201 -22 -36 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 -22 -32 201 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 -21 -33 201 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 -20 -33 201 -20 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 -8 -37 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 -59 -13 201 -58 minecraft:sandstone
execute if score #zs room matches 1 run fill -17 202 -59 -13 202 -58 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 -52 -36 201 -43 minecraft:sandstone
execute if score #zs room matches 1 run fill -39 202 -52 -36 202 -43 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 -50 -10 201 -46 minecraft:sandstone
execute if score #zs room matches 1 run fill -10 202 -50 -10 202 -46 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 -46 -11 201 -46 minecraft:sandstone
execute if score #zs room matches 1 run fill -11 202 -46 -11 202 -46 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 -45 -35 201 -43 minecraft:sandstone
execute if score #zs room matches 1 run fill -35 202 -45 -35 202 -43 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 -44 -34 201 -44 minecraft:sandstone
execute if score #zs room matches 1 run fill -34 202 -44 -34 202 -44 minecraft:red_sand
execute if score #zs room matches 1 run fill -38 201 -42 -36 201 -42 minecraft:sandstone
execute if score #zs room matches 1 run fill -38 202 -42 -36 202 -42 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 -28 -33 201 -25 minecraft:sandstone
execute if score #zs room matches 1 run fill -33 202 -28 -33 202 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 -27 -32 201 -26 minecraft:sandstone
execute if score #zs room matches 1 run fill -32 202 -27 -32 202 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill -31 201 -26 -31 201 -25 minecraft:sandstone
execute if score #zs room matches 1 run fill -31 202 -26 -31 202 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 -23 -33 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill -34 202 -23 -33 202 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 -22 -35 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill -35 202 -22 -35 202 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 201 -57 -7 205 -56 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -8 206 -57 -7 206 -56 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 -56 -9 205 -55 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -9 206 -56 -9 206 -55 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 201 -55 -8 205 -55 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -8 206 -55 -8 206 -55 minecraft:red_sand
execute if score #zs room matches 1 run fill -26 201 -7 -26 205 -7 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -26 206 -7 -26 206 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 -21 -38 205 -19 minecraft:terracotta
execute if score #zs room matches 1 run fill -39 206 -21 -38 206 -19 minecraft:red_sand
execute if score #zs room matches 1 run fill -27 201 -6 -25 205 -6 minecraft:terracotta
execute if score #zs room matches 1 run fill -27 206 -6 -25 206 -6 minecraft:red_sand
execute if score #zs room matches 1 run fill -26 201 -5 -26 205 -5 minecraft:terracotta
execute if score #zs room matches 1 run fill -26 206 -5 -26 206 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 -25 -32 207 -25 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -32 208 -25 -32 208 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 -16 -35 207 -14 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -35 208 -16 -35 208 -14 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 -15 -36 207 -15 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -36 208 -15 -36 208 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 -15 -34 207 -15 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -34 208 -15 -34 208 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 -24 -31 207 -24 minecraft:terracotta
execute if score #zs room matches 1 run fill -33 208 -24 -31 208 -24 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 -23 -32 207 -23 minecraft:terracotta
execute if score #zs room matches 1 run fill -32 208 -23 -32 208 -23 minecraft:red_sand
execute if score #zs room matches 1 run fill -21 186 -55 -13 199 -48 minecraft:sandstone
execute if score #zs room matches 1 run fill -35 186 -10 -31 199 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 186 -54 -14 186 -49 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 187 -54 -14 188 -49 minecraft:sand
execute if score #zs room matches 1 run fill -20 189 -54 -14 201 -49 minecraft:air
execute if score #zs room matches 1 run fill -34 186 -9 -32 186 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill -34 187 -9 -32 188 -2 minecraft:sand
execute if score #zs room matches 2 run fill -34 189 -9 -32 201 -2 minecraft:air
execute if score #zs room matches 3 positioned -29 201 -39 run function rlk:room/prop/sd_palm
execute if score #zs room matches 4 positioned -34 201 -40 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 5 positioned -26 201 -17 run function rlk:room/prop/sd_palm
execute if score #zs room matches 6 positioned -30 201 -29 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned -31 201 -44 run function rlk:room/prop/sd_pots
execute if score #zs room matches 8 positioned -11 201 -52 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned -37 201 -38 run function rlk:room/prop/sd_rock
execute if score #zs room matches 8 positioned -20 201 -48 run function rlk:room/prop/sd_rock
execute if score #zs room matches 8 positioned -31 201 -14 run function rlk:room/prop/sd_palm
execute if score #zs room matches 8 positioned -20 201 -55 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 8 positioned -30 201 -32 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 8 positioned -22 201 -59 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 8 positioned -13 201 -48 run function rlk:room/prop/sd_rock
execute if score #zs room matches 8 positioned -31 201 -59 run function rlk:room/prop/sd_rock
execute if score #zs room matches 8 positioned -23 201 -17 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned -34 201 -34 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned -22 201 -44 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned -36 201 -38 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -33 201 -51 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -5 201 -59 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -26 201 -13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -36 203 -47 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -24 201 -19 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -15 201 -47 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -26 201 -59 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -28 201 -10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -15 201 -50 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -37 201 -12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -8 201 -45 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -39 203 -44 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -38 201 -57 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -25 201 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -38 201 -30 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -12 201 -55 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -37 201 -20 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -11 202 -47 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -4 201 -44 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -29 201 -19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -34 201 -56 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -27 201 -44 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -31 201 -51 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 run setblock -38 207 -21 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -35 209 -14 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -25 207 -6 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -8 207 -57 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -7 207 -57 minecraft:dead_bush keep
return 9
