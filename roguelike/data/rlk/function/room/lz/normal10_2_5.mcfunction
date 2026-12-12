# 구역 건설 (normal10_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 19 -41 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 18 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:red_sand
execute if score #zs room matches 2 run fill -40 201 0 -21 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -40 201 19 -21 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -40 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 2 run fill -40 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 0 -1 200 19 minecraft:red_sand
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -20 201 0 -2 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -20 201 19 -2 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -20 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 4 run fill -20 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -6 200 10 -5 200 12 minecraft:sand
execute if score #zs room matches 4 run fill -32 200 12 -28 200 15 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -34 200 15 -32 200 17 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill -60 206 6 -60 206 7 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -60 203 12 -60 204 16 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -60 206 12 -60 206 17 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -60 201 16 -60 201 16 minecraft:sandstone
execute if score #zs room matches 4 run fill -56 207 0 -53 208 0 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -45 201 0 -41 201 0 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -59 209 0 -55 210 0 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -59 210 0 -54 210 0 minecraft:terracotta
execute if score #zs room matches 4 run fill -58 209 0 -56 210 0 minecraft:sandstone
execute if score #zs room matches 4 run fill -54 208 19 -54 210 19 minecraft:sandstone
execute if score #zs room matches 4 run fill -47 205 19 -42 207 19 minecraft:terracotta
execute if score #zs room matches 4 run fill -51 203 19 -50 204 19 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -50 203 19 -45 203 19 minecraft:terracotta
execute if score #zs room matches 4 run fill -39 203 0 -36 206 0 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -35 209 0 -32 209 0 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -26 208 0 -21 210 0 minecraft:terracotta
execute if score #zs room matches 4 run fill -36 201 0 -32 204 0 minecraft:sandstone
execute if score #zs room matches 4 run fill -27 207 0 -24 209 0 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -34 208 0 -29 210 0 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -38 205 19 -33 208 19 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -31 209 19 -30 209 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -31 207 19 -29 209 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -30 209 19 -25 210 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -1 208 3 -1 210 8 minecraft:sandstone
execute if score #zs room matches 4 run fill -1 204 13 -1 204 17 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -1 208 13 -1 208 16 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -1 207 18 -1 208 18 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -17 201 0 -14 201 0 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -7 208 0 -5 210 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -10 204 0 -10 204 0 minecraft:sandstone
execute if score #zs room matches 4 run fill -18 206 0 -13 207 0 minecraft:sandstone
execute if score #zs room matches 4 run fill -9 204 0 -8 204 0 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -17 209 19 -14 210 19 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill -15 207 19 -11 209 19 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -6 210 19 -4 210 19 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -8 210 19 -6 210 19 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 1 -41 210 18 minecraft:air
execute if score #zs room matches 4 run fill -40 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -49 201 1 -48 201 4 minecraft:red_sand
execute if score #zs room matches 4 run fill -36 201 1 -36 201 1 minecraft:red_sand
execute if score #zs room matches 4 run fill -35 201 2 -35 201 6 minecraft:red_sand
execute if score #zs room matches 4 run fill -47 201 4 -47 201 6 minecraft:red_sand
execute if score #zs room matches 4 run fill -48 201 5 -48 201 5 minecraft:red_sand
execute if score #zs room matches 4 run fill -46 201 5 -46 201 6 minecraft:red_sand
execute if score #zs room matches 4 run fill -45 201 6 -45 201 6 minecraft:red_sand
execute if score #zs room matches 4 run fill -44 201 7 -44 201 8 minecraft:red_sand
execute if score #zs room matches 4 run fill -36 201 7 -36 201 7 minecraft:red_sand
execute if score #zs room matches 4 run fill -43 201 8 -43 201 8 minecraft:red_sand
execute if score #zs room matches 4 run fill -37 201 8 -37 201 8 minecraft:red_sand
execute if score #zs room matches 4 run fill -42 201 9 -38 201 9 minecraft:red_sand
execute if score #zs room matches 4 run fill -52 201 10 -50 201 11 minecraft:red_sand
execute if score #zs room matches 4 run fill -52 201 12 -52 201 17 minecraft:red_sand
execute if score #zs room matches 4 run fill -16 201 12 -16 201 17 minecraft:red_sand
execute if score #zs room matches 4 run fill -17 201 13 -17 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -46 201 14 -46 201 17 minecraft:red_sand
execute if score #zs room matches 4 run fill -18 201 14 -18 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -8 201 14 -8 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -15 201 15 -12 201 17 minecraft:red_sand
execute if score #zs room matches 4 run fill -49 201 16 -47 201 16 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 16 -19 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -7 201 16 -7 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -47 201 17 -47 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -11 201 17 -9 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -55 201 18 -53 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -48 201 18 -48 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -13 201 18 -12 201 18 minecraft:red_sand
execute if score #zs room matches 5 run fill -47 201 1 -44 201 2 minecraft:sandstone
execute if score #zs room matches 5 run fill -47 202 1 -44 202 2 minecraft:red_sand
execute if score #zs room matches 5 run fill -39 201 1 -37 201 1 minecraft:sandstone
execute if score #zs room matches 5 run fill -39 202 1 -37 202 1 minecraft:red_sand
execute if score #zs room matches 5 run fill -43 201 2 -43 201 7 minecraft:sandstone
execute if score #zs room matches 5 run fill -43 202 2 -43 202 7 minecraft:red_sand
execute if score #zs room matches 5 run fill -37 201 2 -36 201 4 minecraft:sandstone
execute if score #zs room matches 5 run fill -37 202 2 -36 202 4 minecraft:red_sand
execute if score #zs room matches 5 run fill -47 201 3 -47 201 3 minecraft:sandstone
execute if score #zs room matches 5 run fill -47 202 3 -47 202 3 minecraft:red_sand
execute if score #zs room matches 5 run fill -44 201 3 -44 201 6 minecraft:sandstone
execute if score #zs room matches 5 run fill -44 202 3 -44 202 6 minecraft:red_sand
execute if score #zs room matches 5 run fill -45 201 5 -45 201 5 minecraft:sandstone
execute if score #zs room matches 5 run fill -45 202 5 -45 202 5 minecraft:red_sand
execute if score #zs room matches 5 run fill -42 201 7 -37 201 7 minecraft:sandstone
execute if score #zs room matches 5 run fill -42 202 7 -37 202 7 minecraft:red_sand
execute if score #zs room matches 5 run fill -42 201 8 -38 201 8 minecraft:sandstone
execute if score #zs room matches 5 run fill -42 202 8 -38 202 8 minecraft:red_sand
execute if score #zs room matches 5 run fill -51 201 12 -50 201 18 minecraft:sandstone
execute if score #zs room matches 5 run fill -51 202 12 -50 202 18 minecraft:red_sand
execute if score #zs room matches 5 run fill -49 201 15 -47 201 15 minecraft:sandstone
execute if score #zs room matches 5 run fill -49 202 15 -47 202 15 minecraft:red_sand
execute if score #zs room matches 5 run fill -11 201 16 -9 201 16 minecraft:sandstone
execute if score #zs room matches 5 run fill -11 202 16 -9 202 16 minecraft:red_sand
execute if score #zs room matches 5 run fill -49 201 17 -48 201 17 minecraft:sandstone
execute if score #zs room matches 5 run fill -49 202 17 -48 202 17 minecraft:red_sand
execute if score #zs room matches 5 run fill -52 201 18 -52 201 18 minecraft:sandstone
execute if score #zs room matches 5 run fill -52 202 18 -52 202 18 minecraft:red_sand
execute if score #zs room matches 5 run fill -49 201 18 -49 201 18 minecraft:sandstone
execute if score #zs room matches 5 run fill -49 202 18 -49 202 18 minecraft:red_sand
execute if score #zs room matches 5 run fill -42 201 2 -38 202 6 minecraft:sandstone
execute if score #zs room matches 5 run fill -42 203 2 -38 203 6 minecraft:red_sand
execute if score #zs room matches 5 run fill -49 201 14 -48 202 14 minecraft:sandstone
execute if score #zs room matches 5 run fill -49 203 14 -48 203 14 minecraft:red_sand
execute if score #zs room matches 5 run fill -10 201 15 -10 202 15 minecraft:sandstone
execute if score #zs room matches 5 run fill -10 203 15 -10 203 15 minecraft:red_sand
execute if score #zs room matches 5 run fill -47 201 14 -47 202 14 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -47 203 14 -47 203 14 minecraft:red_sand
execute if score #zs room matches 5 run fill -11 201 15 -11 202 15 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -11 203 15 -11 203 15 minecraft:red_sand
execute if score #zs room matches 5 run fill -9 201 15 -9 202 15 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -9 203 15 -9 203 15 minecraft:red_sand
execute if score #zs room matches 5 run fill -48 201 7 -46 203 9 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -48 204 7 -46 204 9 minecraft:red_sand
execute if score #zs room matches 5 run fill -49 201 8 -49 203 13 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -49 204 8 -49 204 13 minecraft:red_sand
execute if score #zs room matches 5 run fill -45 201 8 -45 203 13 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -45 204 8 -45 204 13 minecraft:red_sand
execute if score #zs room matches 5 run fill -9 201 11 -9 203 14 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -9 204 11 -9 204 14 minecraft:red_sand
execute if score #zs room matches 5 run fill -15 201 12 -10 203 14 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -15 204 12 -10 204 14 minecraft:red_sand
execute if score #zs room matches 5 run fill -49 201 7 -49 203 7 minecraft:terracotta
execute if score #zs room matches 5 run fill -49 204 7 -49 204 7 minecraft:red_sand
execute if score #zs room matches 5 run fill -45 201 7 -45 203 7 minecraft:terracotta
execute if score #zs room matches 5 run fill -45 204 7 -45 204 7 minecraft:red_sand
execute if score #zs room matches 5 run fill -48 201 10 -46 203 13 minecraft:terracotta
execute if score #zs room matches 5 run fill -48 204 10 -46 204 13 minecraft:red_sand
execute if score #zs room matches 5 run fill -15 201 11 -10 203 11 minecraft:terracotta
execute if score #zs room matches 5 run fill -15 204 11 -10 204 11 minecraft:red_sand
execute if score #zs room matches 5 run fill -37 201 12 -37 205 13 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -37 206 12 -37 206 13 minecraft:red_sand
execute if score #zs room matches 5 run fill -36 201 12 -36 205 13 minecraft:terracotta
execute if score #zs room matches 5 run fill -36 206 12 -36 206 13 minecraft:red_sand
execute if score #zs room matches 5 run fill -16 201 18 -16 206 18 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -16 207 18 -16 207 18 minecraft:red_sand
execute if score #zs room matches 5 run fill -15 201 18 -14 206 18 minecraft:terracotta
execute if score #zs room matches 5 run fill -15 207 18 -14 207 18 minecraft:red_sand
execute if score #zs room matches 5 run fill -43 201 1 -40 207 1 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -43 208 1 -40 208 1 minecraft:red_sand
execute if score #zs room matches 5 run fill -55 201 3 -55 207 5 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -55 208 3 -55 208 5 minecraft:red_sand
execute if score #zs room matches 5 run fill -45 201 3 -45 207 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -45 208 3 -45 208 4 minecraft:red_sand
execute if score #zs room matches 5 run fill -56 201 4 -56 207 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -56 208 4 -56 208 4 minecraft:red_sand
execute if score #zs room matches 5 run fill -37 201 5 -36 207 5 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -37 208 5 -36 208 5 minecraft:red_sand
execute if score #zs room matches 5 run fill -37 201 6 -37 207 6 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -37 208 6 -37 208 6 minecraft:red_sand
execute if score #zs room matches 5 run fill -13 201 7 -12 207 7 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -13 208 7 -12 208 7 minecraft:red_sand
execute if score #zs room matches 5 run fill -13 201 8 -13 207 8 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -13 208 8 -13 208 8 minecraft:red_sand
execute if score #zs room matches 5 run fill -46 201 3 -46 207 4 minecraft:terracotta
execute if score #zs room matches 5 run fill -46 208 3 -46 208 4 minecraft:red_sand
execute if score #zs room matches 5 run fill -54 201 4 -54 207 4 minecraft:terracotta
execute if score #zs room matches 5 run fill -54 208 4 -54 208 4 minecraft:red_sand
execute if score #zs room matches 5 run fill -36 201 6 -36 207 6 minecraft:terracotta
execute if score #zs room matches 5 run fill -36 208 6 -36 208 6 minecraft:red_sand
execute if score #zs room matches 5 run fill -12 201 8 -12 207 8 minecraft:terracotta
execute if score #zs room matches 5 run fill -12 208 8 -12 208 8 minecraft:red_sand
execute if score #zs room matches 5 positioned -21 201 9 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 5 positioned -43 201 18 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned -59 201 13 run function rlk:room/prop/sd_pots
execute if score #zs room matches 5 positioned -23 201 4 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 5 positioned -56 201 8 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned -12 205 11 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned -52 201 6 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 5 positioned -28 201 18 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 5 positioned -17 201 3 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 5 positioned -49 202 16 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned -33 201 1 run function rlk:room/prop/sd_pots
execute if score #zs room matches 5 positioned -8 201 10 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned -55 201 7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -31 201 16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -7 201 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -20 201 2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -46 205 10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -56 201 15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -3 201 8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -22 201 15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -31 201 8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -54 201 6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -55 201 15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -38 204 4 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -15 201 7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -50 201 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -40 201 11 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -48 205 12 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -38 203 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -16 201 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -21 201 5 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -25 201 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 run setblock -46 209 3 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -40 209 1 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -36 209 6 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -16 208 18 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -14 208 18 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -12 209 8 minecraft:dead_bush keep
return 6
