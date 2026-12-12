# 구역 건설 (normal5_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -21 19 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -22 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:red_sand
execute if score #zs room matches 2 run fill 20 201 -60 20 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 21 201 -60 38 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 21 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:red_sand
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 20 201 -21 38 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 20 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 22 200 -49 25 200 -48 minecraft:sandstone
execute if score #zs room matches 4 run fill 33 200 -30 37 200 -27 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 14 200 -32 16 200 -30 minecraft:sandstone
execute if score #zs room matches 4 run fill 25 200 -52 28 200 -51 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 33 200 -42 36 200 -41 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 27 200 -57 30 200 -56 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 31 200 -27 34 200 -26 minecraft:sandstone
execute if score #zs room matches 4 run fill 26 200 -44 29 200 -43 minecraft:sand
execute if score #zs room matches 4 run fill 22 200 -38 24 200 -35 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 0 207 -23 0 210 -21 minecraft:sandstone
execute if score #zs room matches 4 run fill 0 201 -28 0 204 -26 minecraft:sandstone
execute if score #zs room matches 4 run fill 0 205 -38 0 206 -34 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 0 205 -33 0 205 -28 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 0 202 -29 0 202 -24 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 0 208 -32 0 209 -29 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 11 204 -40 14 205 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 2 206 -40 5 209 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 1 208 -40 5 208 -40 minecraft:sandstone
execute if score #zs room matches 4 run fill 5 206 -21 10 207 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 9 204 -21 12 207 -21 minecraft:sandstone
execute if score #zs room matches 4 run fill 5 208 -21 6 210 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 8 210 -21 12 210 -21 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 6 206 -21 7 206 -21 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 3 209 -21 6 210 -21 minecraft:terracotta
execute if score #zs room matches 4 run fill 20 201 -53 20 203 -53 minecraft:sandstone
execute if score #zs room matches 4 run fill 20 207 -47 20 207 -46 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 20 209 -54 20 209 -52 minecraft:sandstone
execute if score #zs room matches 4 run fill 20 209 -51 20 209 -47 minecraft:sandstone
execute if score #zs room matches 4 run fill 20 202 -50 20 205 -48 minecraft:sandstone
execute if score #zs room matches 4 run fill 39 203 -54 39 204 -50 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 39 209 -45 39 210 -45 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 39 210 -52 39 210 -48 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 39 204 -60 39 204 -59 minecraft:sandstone
execute if score #zs room matches 4 run fill 39 201 -46 39 204 -45 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 39 208 -58 39 210 -58 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 21 208 -60 22 208 -60 minecraft:terracotta
execute if score #zs room matches 5 run fill 28 201 -60 31 202 -60 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 33 208 -60 38 210 -60 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 39 203 -32 39 204 -30 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 39 201 -31 39 202 -28 minecraft:terracotta
execute if score #zs room matches 5 run fill 39 210 -39 39 210 -34 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 39 210 -31 39 210 -28 minecraft:terracotta
execute if score #zs room matches 5 run fill 22 206 -21 25 209 -21 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 32 208 -21 37 210 -21 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 33 210 -21 37 210 -21 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 33 201 -21 34 204 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -21 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 19 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 32 201 -54 36 201 -54 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 -53 32 201 -53 minecraft:red_sand
execute if score #zs room matches 5 run fill 36 201 -53 37 201 -53 minecraft:red_sand
execute if score #zs room matches 5 run fill 30 201 -52 31 201 -52 minecraft:red_sand
execute if score #zs room matches 5 run fill 37 201 -52 38 201 -52 minecraft:red_sand
execute if score #zs room matches 5 run fill 30 201 -51 30 201 -48 minecraft:red_sand
execute if score #zs room matches 5 run fill 38 201 -51 38 201 -49 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 -48 31 201 -47 minecraft:red_sand
execute if score #zs room matches 5 run fill 37 201 -48 37 201 -47 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 -47 32 201 -46 minecraft:red_sand
execute if score #zs room matches 5 run fill 36 201 -47 36 201 -46 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 -46 35 201 -46 minecraft:red_sand
execute if score #zs room matches 5 run fill 16 201 -27 18 201 -26 minecraft:red_sand
execute if score #zs room matches 5 run fill 19 201 -26 19 201 -25 minecraft:red_sand
execute if score #zs room matches 5 run fill 35 201 -26 35 201 -24 minecraft:red_sand
execute if score #zs room matches 5 run fill 16 201 -25 16 201 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill 20 201 -25 20 201 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill 27 201 -25 34 201 -24 minecraft:red_sand
execute if score #zs room matches 5 run fill 21 201 -24 21 201 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill 28 201 -23 34 201 -23 minecraft:red_sand
execute if score #zs room matches 5 run fill 29 201 -22 33 201 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 -53 35 201 -47 minecraft:sandstone
execute if score #zs room matches 5 run fill 33 202 -53 35 202 -47 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 -52 32 201 -48 minecraft:sandstone
execute if score #zs room matches 5 run fill 32 202 -52 32 202 -48 minecraft:red_sand
execute if score #zs room matches 5 run fill 36 201 -52 36 201 -48 minecraft:sandstone
execute if score #zs room matches 5 run fill 36 202 -52 36 202 -48 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 -51 31 201 -49 minecraft:sandstone
execute if score #zs room matches 5 run fill 31 202 -51 31 202 -49 minecraft:red_sand
execute if score #zs room matches 5 run fill 37 201 -51 37 201 -49 minecraft:sandstone
execute if score #zs room matches 5 run fill 37 202 -51 37 202 -49 minecraft:red_sand
execute if score #zs room matches 5 run fill 17 201 -25 18 201 -22 minecraft:sandstone
execute if score #zs room matches 5 run fill 17 202 -25 18 202 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill 19 201 -24 19 201 -22 minecraft:sandstone
execute if score #zs room matches 5 run fill 19 202 -24 19 202 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill 26 201 -55 27 205 -55 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 26 206 -55 27 206 -55 minecraft:red_sand
execute if score #zs room matches 5 run fill 25 201 -54 26 205 -53 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 25 206 -54 26 206 -53 minecraft:red_sand
execute if score #zs room matches 5 run fill 38 201 -31 38 205 -28 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 38 206 -31 38 206 -28 minecraft:red_sand
execute if score #zs room matches 5 run fill 23 201 -28 24 205 -27 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 23 206 -28 24 206 -27 minecraft:red_sand
execute if score #zs room matches 5 run fill 27 201 -54 27 205 -54 minecraft:terracotta
execute if score #zs room matches 5 run fill 27 206 -54 27 206 -54 minecraft:red_sand
execute if score #zs room matches 5 run fill 30 201 -55 31 207 -54 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 30 208 -55 31 208 -54 minecraft:red_sand
execute if score #zs room matches 5 run fill 38 201 -48 38 207 -44 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 38 208 -48 38 208 -44 minecraft:red_sand
execute if score #zs room matches 5 positioned 28 201 -59 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 5 positioned 33 201 -43 run function rlk:room/prop/sd_pots
execute if score #zs room matches 5 positioned 30 201 -45 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned 20 202 -24 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 26 201 -50 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 5 positioned 9 201 -28 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned 26 201 -41 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 8 201 -35 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned 13 201 -31 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 15 201 -37 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 30 201 -37 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 5 positioned 24 201 -37 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 5 positioned 30 201 -44 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 28 201 -36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 37 201 -44 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 36 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 21 202 -22 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 38 201 -25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 17 201 -38 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 36 201 -36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 28 201 -40 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 23 201 -57 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 2 201 -25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 17 203 -24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 35 203 -47 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 31 202 -53 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 30 201 -47 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 2 201 -37 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 24 201 -36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 21 201 -57 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 4 201 -35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 3 201 -32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 33 201 -44 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 18 202 -26 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 run setblock 27 207 -55 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 38 207 -31 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 38 207 -30 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 38 207 -28 minecraft:dead_bush keep
return 6
