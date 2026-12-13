# 구역 건설 (normal23_7, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:red_sand
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 20 201 -60 38 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 20 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 2 run fill 20 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:red_sand
execute if score #zs room matches 3 run fill 20 201 -40 20 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 21 201 -21 38 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 21 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 21 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 2 200 -47 5 200 -46 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 24 200 -53 28 200 -50 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 4 200 -52 6 200 -49 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 24 200 -27 28 200 -24 minecraft:sand
execute if score #zs room matches 4 run fill 34 200 -26 37 200 -24 minecraft:sand
execute if score #zs room matches 4 run fill 0 206 -55 0 206 -51 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 0 207 -58 0 207 -54 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 0 202 -51 0 204 -47 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 0 205 -48 0 207 -48 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 14 201 -60 17 204 -60 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 13 204 -60 18 205 -60 minecraft:sandstone
execute if score #zs room matches 4 run fill 7 208 -60 9 208 -60 minecraft:sandstone
execute if score #zs room matches 4 run fill 1 201 -60 1 201 -60 minecraft:sandstone
execute if score #zs room matches 4 run fill 3 201 -41 4 201 -41 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 2 201 -41 5 204 -41 minecraft:sandstone
execute if score #zs room matches 4 run fill 6 209 -41 11 210 -41 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 39 206 -50 39 206 -46 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 39 203 -52 39 204 -50 minecraft:sandstone
execute if score #zs room matches 4 run fill 39 210 -50 39 210 -48 minecraft:sandstone
execute if score #zs room matches 4 run fill 22 209 -60 27 209 -60 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 25 210 -60 29 210 -60 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 29 203 -60 30 204 -60 minecraft:sandstone
execute if score #zs room matches 4 run fill 20 201 -23 20 201 -21 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 20 207 -29 20 209 -24 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 20 208 -26 20 209 -23 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 20 203 -28 20 204 -23 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 39 201 -29 39 203 -28 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 39 201 -31 39 202 -26 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 39 201 -34 39 202 -32 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 39 204 -38 39 204 -37 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 27 205 -21 28 205 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 29 201 -21 34 202 -21 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 34 205 -21 38 208 -21 minecraft:terracotta
execute if score #zs room matches 4 run fill 33 210 -21 36 210 -21 minecraft:sandstone
execute if score #zs room matches 4 run fill 36 209 -21 37 210 -21 minecraft:sandstone
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 6 201 -59 9 201 -59 minecraft:red_sand
execute if score #zs room matches 5 run fill 25 201 -59 25 201 -57 minecraft:red_sand
execute if score #zs room matches 5 run fill 35 201 -59 35 201 -57 minecraft:red_sand
execute if score #zs room matches 5 run fill 5 201 -58 6 201 -57 minecraft:red_sand
execute if score #zs room matches 5 run fill 9 201 -58 9 201 -53 minecraft:red_sand
execute if score #zs room matches 5 run fill 6 201 -56 6 201 -53 minecraft:red_sand
execute if score #zs room matches 5 run fill 26 201 -56 26 201 -55 minecraft:red_sand
execute if score #zs room matches 5 run fill 34 201 -56 34 201 -55 minecraft:red_sand
execute if score #zs room matches 5 run fill 27 201 -55 33 201 -55 minecraft:red_sand
execute if score #zs room matches 5 run fill 7 201 -53 8 201 -52 minecraft:red_sand
execute if score #zs room matches 5 run fill 10 201 -52 16 201 -52 minecraft:red_sand
execute if score #zs room matches 5 run fill 8 201 -51 9 201 -50 minecraft:red_sand
execute if score #zs room matches 5 run fill 15 201 -51 16 201 -50 minecraft:red_sand
execute if score #zs room matches 5 run fill 9 201 -49 11 201 -49 minecraft:red_sand
execute if score #zs room matches 5 run fill 13 201 -49 15 201 -49 minecraft:red_sand
execute if score #zs room matches 5 run fill 7 201 -48 7 201 -46 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 -42 38 201 -41 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 -41 31 201 -39 minecraft:red_sand
execute if score #zs room matches 5 run fill 30 201 -40 30 201 -32 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 -40 32 201 -40 minecraft:red_sand
execute if score #zs room matches 5 run fill 38 201 -40 38 201 -40 minecraft:red_sand
execute if score #zs room matches 5 run fill 25 201 -39 27 201 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill 29 201 -39 29 201 -32 minecraft:red_sand
execute if score #zs room matches 5 run fill 23 201 -38 24 201 -32 minecraft:red_sand
execute if score #zs room matches 5 run fill 28 201 -38 28 201 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill 22 201 -36 22 201 -34 minecraft:red_sand
execute if score #zs room matches 5 run fill 25 201 -34 26 201 -32 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 -33 31 201 -31 minecraft:red_sand
execute if score #zs room matches 5 run fill 27 201 -32 28 201 -32 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 -32 32 201 -30 minecraft:red_sand
execute if score #zs room matches 5 run fill 38 201 -32 38 201 -31 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 -31 37 201 -31 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 -30 36 201 -30 minecraft:red_sand
execute if score #zs room matches 5 run fill 26 201 -59 27 201 -57 minecraft:sandstone
execute if score #zs room matches 5 run fill 26 202 -59 27 202 -57 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 -59 34 201 -57 minecraft:sandstone
execute if score #zs room matches 5 run fill 33 202 -59 34 202 -57 minecraft:red_sand
execute if score #zs room matches 5 run fill 7 201 -58 8 201 -54 minecraft:sandstone
execute if score #zs room matches 5 run fill 7 202 -58 8 202 -54 minecraft:red_sand
execute if score #zs room matches 5 run fill 27 201 -56 33 201 -56 minecraft:sandstone
execute if score #zs room matches 5 run fill 27 202 -56 33 202 -56 minecraft:red_sand
execute if score #zs room matches 5 run fill 9 201 -52 9 201 -52 minecraft:sandstone
execute if score #zs room matches 5 run fill 9 202 -52 9 202 -52 minecraft:red_sand
execute if score #zs room matches 5 run fill 10 201 -51 14 201 -50 minecraft:sandstone
execute if score #zs room matches 5 run fill 10 202 -51 14 202 -50 minecraft:red_sand
execute if score #zs room matches 5 run fill 12 201 -49 12 201 -49 minecraft:sandstone
execute if score #zs room matches 5 run fill 12 202 -49 12 202 -49 minecraft:red_sand
execute if score #zs room matches 5 run fill 8 201 -47 8 201 -47 minecraft:sandstone
execute if score #zs room matches 5 run fill 8 202 -47 8 202 -47 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 -40 37 201 -32 minecraft:sandstone
execute if score #zs room matches 5 run fill 33 202 -40 37 202 -32 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 -39 32 201 -33 minecraft:sandstone
execute if score #zs room matches 5 run fill 32 202 -39 32 202 -33 minecraft:red_sand
execute if score #zs room matches 5 run fill 38 201 -39 38 201 -33 minecraft:sandstone
execute if score #zs room matches 5 run fill 38 202 -39 38 202 -33 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 -38 31 201 -34 minecraft:sandstone
execute if score #zs room matches 5 run fill 31 202 -38 31 202 -34 minecraft:red_sand
execute if score #zs room matches 5 run fill 8 201 -48 8 201 -48 minecraft:terracotta
execute if score #zs room matches 5 run fill 8 202 -48 8 202 -48 minecraft:red_sand
execute if score #zs room matches 5 run fill 8 201 -46 8 201 -46 minecraft:terracotta
execute if score #zs room matches 5 run fill 8 202 -46 8 202 -46 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 -59 32 202 -57 minecraft:sandstone
execute if score #zs room matches 5 run fill 31 203 -59 32 203 -57 minecraft:red_sand
execute if score #zs room matches 5 run fill 28 201 -58 30 202 -57 minecraft:sandstone
execute if score #zs room matches 5 run fill 28 203 -58 30 203 -57 minecraft:red_sand
execute if score #zs room matches 5 run fill 12 201 -48 14 202 -47 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 12 203 -48 14 203 -47 minecraft:red_sand
execute if score #zs room matches 5 run fill 9 201 -44 14 202 -43 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 9 203 -44 14 203 -43 minecraft:red_sand
execute if score #zs room matches 5 run fill 12 201 -42 14 202 -42 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 12 203 -42 14 203 -42 minecraft:red_sand
execute if score #zs room matches 5 run fill 9 201 -48 11 202 -45 minecraft:terracotta
execute if score #zs room matches 5 run fill 9 203 -48 11 203 -45 minecraft:red_sand
execute if score #zs room matches 5 run fill 12 201 -46 14 202 -45 minecraft:terracotta
execute if score #zs room matches 5 run fill 12 203 -46 14 203 -45 minecraft:red_sand
execute if score #zs room matches 5 run fill 9 201 -42 11 202 -42 minecraft:terracotta
execute if score #zs room matches 5 run fill 9 203 -42 11 203 -42 minecraft:red_sand
execute if score #zs room matches 5 run fill 23 201 -57 23 206 -57 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 23 207 -57 23 207 -57 minecraft:red_sand
execute if score #zs room matches 5 run fill 24 201 -56 24 206 -56 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 24 207 -56 24 207 -56 minecraft:red_sand
execute if score #zs room matches 5 run fill 24 201 -57 24 206 -57 minecraft:terracotta
execute if score #zs room matches 5 run fill 24 207 -57 24 207 -57 minecraft:red_sand
execute if score #zs room matches 5 run fill 23 201 -56 23 206 -56 minecraft:terracotta
execute if score #zs room matches 5 run fill 23 207 -56 23 207 -56 minecraft:red_sand
execute if score #zs room matches 5 run fill 28 201 -59 29 207 -59 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 28 208 -59 29 208 -59 minecraft:red_sand
execute if score #zs room matches 5 run fill 27 201 -34 28 207 -33 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 27 208 -34 28 208 -33 minecraft:red_sand
execute if score #zs room matches 5 run fill 37 201 -30 38 207 -28 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 37 208 -30 38 208 -28 minecraft:red_sand
execute if score #zs room matches 5 run fill 30 201 -59 30 207 -59 minecraft:terracotta
execute if score #zs room matches 5 run fill 30 208 -59 30 208 -59 minecraft:red_sand
execute if score #zs room matches 5 positioned 20 201 -46 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 5 positioned 23 201 -44 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned 30 201 -25 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 5 positioned 18 201 -53 run function rlk:room/prop/sd_pots
execute if score #zs room matches 5 positioned 15 201 -46 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 10 204 -44 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 33 203 -32 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 7 201 -42 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 24 201 -43 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 6 202 -58 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 31 201 -48 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 26 201 -53 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 25 201 -56 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 7 203 -57 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 35 201 -28 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 11 201 -59 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 36 201 -59 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 32 201 -52 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 13 201 -56 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 22 201 -24 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 37 203 -33 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 30 202 -37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 24 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 run setblock 23 208 -56 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 24 208 -56 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 29 209 -59 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 38 209 -30 minecraft:dead_bush keep
execute if score #zs room matches 6 positioned 10 204 -48 run function rlk:room/prop/sd_obelisk
return 6
