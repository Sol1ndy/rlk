# 구역 건설 (normal0_3, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 39 201 -60 39 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -60 38 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:red_sand
execute if score #zs room matches 2 run fill 20 201 -40 20 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 -21 39 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 -40 39 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -40 39 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -40 59 200 -21 minecraft:red_sand
execute if score #zs room matches 3 run fill 59 201 -40 59 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 40 201 -40 58 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 40 201 -21 58 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 40 201 -39 58 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -39 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 53 200 -31 55 200 -29 minecraft:sand
execute if score #zs room matches 4 run fill 27 200 -48 28 200 -45 minecraft:sand
execute if score #zs room matches 4 run fill 22 200 -31 25 200 -29 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 23 200 -54 25 200 -53 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 24 200 -48 28 200 -46 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 20 207 -60 20 210 -55 minecraft:sandstone
execute if score #zs room matches 4 run fill 20 209 -52 20 210 -50 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 20 205 -50 20 208 -47 minecraft:sandstone
execute if score #zs room matches 4 run fill 20 201 -49 20 202 -45 minecraft:terracotta
execute if score #zs room matches 4 run fill 39 210 -56 39 210 -53 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 39 210 -50 39 210 -49 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 39 203 -56 39 203 -53 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 39 205 -59 39 207 -58 minecraft:terracotta
execute if score #zs room matches 4 run fill 22 205 -60 25 206 -60 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 20 205 -60 23 205 -60 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 29 204 -60 32 206 -60 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 29 207 -60 29 209 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 33 202 -60 38 204 -60 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 20 201 -32 20 202 -32 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 20 209 -21 20 209 -21 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill 20 201 -37 20 201 -34 minecraft:sandstone
execute if score #zs room matches 4 run fill 33 210 -21 37 210 -21 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 24 202 -21 29 205 -21 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 25 209 -21 28 210 -21 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 23 203 -21 24 206 -21 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 21 207 -21 23 209 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 59 206 -24 59 208 -24 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 59 204 -35 59 204 -32 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 59 207 -31 59 209 -28 minecraft:sandstone
execute if score #zs room matches 4 run fill 59 209 -24 59 210 -23 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 55 204 -40 59 206 -40 minecraft:terracotta
execute if score #zs room matches 4 run fill 42 209 -40 47 210 -40 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 41 207 -40 45 209 -40 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 51 201 -40 54 201 -40 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 40 208 -21 44 209 -21 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 41 208 -21 45 210 -21 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 55 208 -21 55 210 -21 minecraft:sandstone
execute if score #zs room matches 4 run fill 46 201 -21 51 202 -21 minecraft:terracotta
execute if score #zs room matches 4 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -21 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 39 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -39 58 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 32 201 -55 34 201 -55 minecraft:red_sand
execute if score #zs room matches 4 run fill 26 201 -45 26 201 -41 minecraft:red_sand
execute if score #zs room matches 4 run fill 21 201 -44 25 201 -44 minecraft:red_sand
execute if score #zs room matches 4 run fill 25 201 -41 25 201 -40 minecraft:red_sand
execute if score #zs room matches 4 run fill 24 201 -40 24 201 -39 minecraft:red_sand
execute if score #zs room matches 4 run fill 29 201 -40 33 201 -39 minecraft:red_sand
execute if score #zs room matches 5 run fill 21 201 -39 23 201 -39 minecraft:red_sand
execute if score #zs room matches 5 run fill 28 201 -39 28 201 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill 34 201 -39 34 201 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill 51 201 -39 51 201 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill 27 201 -38 27 201 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill 29 201 -38 29 201 -38 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 -38 33 201 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill 35 201 -38 35 201 -38 minecraft:red_sand
execute if score #zs room matches 5 run fill 26 201 -37 26 201 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 -36 31 201 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill 35 201 -36 35 201 -23 minecraft:red_sand
execute if score #zs room matches 5 run fill 52 201 -36 52 201 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill 58 201 -36 58 201 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill 29 201 -35 30 201 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill 36 201 -35 36 201 -30 minecraft:red_sand
execute if score #zs room matches 5 run fill 53 201 -35 57 201 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill 38 201 -33 39 201 -31 minecraft:red_sand
execute if score #zs room matches 5 run fill 37 201 -32 37 201 -31 minecraft:red_sand
execute if score #zs room matches 5 run fill 39 201 -30 39 201 -29 minecraft:red_sand
execute if score #zs room matches 5 run fill 40 201 -28 45 201 -28 minecraft:red_sand
execute if score #zs room matches 5 run fill 44 201 -27 45 201 -26 minecraft:red_sand
execute if score #zs room matches 5 run fill 43 201 -26 43 201 -23 minecraft:red_sand
execute if score #zs room matches 5 run fill 34 201 -25 34 201 -24 minecraft:red_sand
execute if score #zs room matches 5 run fill 44 201 -25 44 201 -24 minecraft:red_sand
execute if score #zs room matches 5 run fill 36 201 -24 36 201 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill 42 201 -24 42 201 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill 37 201 -23 38 201 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill 40 201 -23 41 201 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill 39 201 -22 39 201 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 -54 33 201 -54 minecraft:sandstone
execute if score #zs room matches 5 run fill 33 202 -54 33 202 -54 minecraft:red_sand
execute if score #zs room matches 5 run fill 21 201 -43 25 201 -42 minecraft:sandstone
execute if score #zs room matches 5 run fill 21 202 -43 25 202 -42 minecraft:red_sand
execute if score #zs room matches 5 run fill 21 201 -41 24 201 -41 minecraft:sandstone
execute if score #zs room matches 5 run fill 21 202 -41 24 202 -41 minecraft:red_sand
execute if score #zs room matches 5 run fill 21 201 -40 23 201 -40 minecraft:sandstone
execute if score #zs room matches 5 run fill 21 202 -40 23 202 -40 minecraft:red_sand
execute if score #zs room matches 5 run fill 52 201 -39 52 201 -37 minecraft:sandstone
execute if score #zs room matches 5 run fill 52 202 -39 52 202 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill 58 201 -39 58 201 -37 minecraft:sandstone
execute if score #zs room matches 5 run fill 58 202 -39 58 202 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill 53 201 -37 53 201 -36 minecraft:sandstone
execute if score #zs room matches 5 run fill 53 202 -37 53 202 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill 57 201 -37 57 201 -36 minecraft:sandstone
execute if score #zs room matches 5 run fill 57 202 -37 57 202 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill 54 201 -36 56 201 -36 minecraft:sandstone
execute if score #zs room matches 5 run fill 54 202 -36 56 202 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill 37 201 -30 38 201 -24 minecraft:sandstone
execute if score #zs room matches 5 run fill 37 202 -30 38 202 -24 minecraft:red_sand
execute if score #zs room matches 5 run fill 36 201 -29 36 201 -25 minecraft:sandstone
execute if score #zs room matches 5 run fill 36 202 -29 36 202 -25 minecraft:red_sand
execute if score #zs room matches 5 run fill 39 201 -28 39 201 -23 minecraft:sandstone
execute if score #zs room matches 5 run fill 39 202 -28 39 202 -23 minecraft:red_sand
execute if score #zs room matches 5 run fill 40 201 -27 43 201 -27 minecraft:sandstone
execute if score #zs room matches 5 run fill 40 202 -27 43 202 -27 minecraft:red_sand
execute if score #zs room matches 5 run fill 40 201 -26 42 201 -25 minecraft:sandstone
execute if score #zs room matches 5 run fill 40 202 -26 42 202 -25 minecraft:red_sand
execute if score #zs room matches 5 run fill 40 201 -24 41 201 -24 minecraft:sandstone
execute if score #zs room matches 5 run fill 40 202 -24 41 202 -24 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 -54 32 201 -54 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 32 202 -54 32 202 -54 minecraft:red_sand
execute if score #zs room matches 5 run fill 34 201 -54 34 201 -54 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 34 202 -54 34 202 -54 minecraft:red_sand
execute if score #zs room matches 5 run fill 53 201 -39 57 202 -38 minecraft:sandstone
execute if score #zs room matches 5 run fill 53 203 -39 57 203 -38 minecraft:red_sand
execute if score #zs room matches 5 run fill 54 201 -37 56 202 -37 minecraft:sandstone
execute if score #zs room matches 5 run fill 54 203 -37 56 203 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 -53 38 202 -53 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 32 203 -53 38 203 -53 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 -52 38 202 -51 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 33 203 -52 38 203 -51 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 -50 35 202 -49 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 32 203 -50 35 203 -49 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 -48 32 202 -48 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 32 203 -48 32 203 -48 minecraft:red_sand
execute if score #zs room matches 5 run fill 36 201 -48 38 202 -48 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 36 203 -48 38 203 -48 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 -52 32 202 -51 minecraft:terracotta
execute if score #zs room matches 5 run fill 32 203 -52 32 203 -51 minecraft:red_sand
execute if score #zs room matches 5 run fill 36 201 -50 38 202 -49 minecraft:terracotta
execute if score #zs room matches 5 run fill 36 203 -50 38 203 -49 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 -48 35 202 -48 minecraft:terracotta
execute if score #zs room matches 5 run fill 33 203 -48 35 203 -48 minecraft:red_sand
execute if score #zs room matches 5 run fill 30 201 -23 32 205 -22 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 30 206 -23 32 206 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 -22 33 205 -22 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 33 206 -22 33 206 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill 28 201 -23 29 205 -22 minecraft:terracotta
execute if score #zs room matches 5 run fill 28 206 -23 29 206 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 -23 33 205 -23 minecraft:terracotta
execute if score #zs room matches 5 run fill 33 206 -23 33 206 -23 minecraft:red_sand
execute if score #zs room matches 5 run fill 30 201 -38 31 207 -37 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 30 208 -38 31 208 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill 36 201 -38 36 207 -36 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 36 208 -38 36 208 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill 35 201 -37 35 207 -37 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 35 208 -37 35 208 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill 37 201 -37 37 207 -37 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 37 208 -37 37 208 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill 29 201 -36 30 207 -36 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 29 208 -36 30 208 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill 48 201 -32 49 207 -32 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 48 208 -32 49 208 -32 minecraft:red_sand
execute if score #zs room matches 5 run fill 29 201 -37 29 207 -37 minecraft:terracotta
execute if score #zs room matches 5 run fill 29 208 -37 29 208 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill 48 201 -33 49 207 -33 minecraft:terracotta
execute if score #zs room matches 5 run fill 48 208 -33 49 208 -33 minecraft:red_sand
execute if score #zs room matches 5 positioned 46 201 -22 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 21 201 -22 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned 31 201 -49 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 5 positioned 54 201 -28 run function rlk:room/prop/sd_palm
execute if score #zs room matches 5 positioned 45 201 -36 run function rlk:room/prop/sd_pots
execute if score #zs room matches 5 positioned 39 201 -34 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 5 positioned 41 202 -28 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 5 positioned 28 201 -55 run function rlk:room/prop/sd_pots
execute if score #zs room matches 5 positioned 32 201 -41 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned 24 203 -42 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 50 201 -24 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 38 203 -25 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned 26 201 -25 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 28 201 -59 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 37 201 -42 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 38 201 -56 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 27 202 -35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 32 201 -34 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 40 202 -22 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 46 201 -22 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 25 201 -24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 26 201 -49 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 46 201 -33 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 52 203 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 46 201 -34 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 29 201 -46 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 24 201 -29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 37 203 -25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 50 201 -38 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 21 201 -32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 37 201 -35 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 29 201 -56 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 35 201 -43 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 36 201 -43 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 run setblock 29 209 -37 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 30 207 -22 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 31 209 -37 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 32 207 -22 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 33 207 -23 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 37 209 -37 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 49 209 -33 minecraft:dead_bush keep
return 6
