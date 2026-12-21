# 구역 건설 (normal7_4, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 19 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 39 -41 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 20 -41 208 38 minecraft:air
execute if score #zs room matches 1 run fill -59 209 20 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 201 0 -22 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 1 run fill -40 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill -21 201 20 -21 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 201 39 -22 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 1 run fill -40 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -44 200 10 -41 200 12 minecraft:sand
execute if score #zs room matches 1 run fill -44 200 7 -41 200 9 minecraft:sand
execute if score #zs room matches 1 run fill -41 200 15 -39 200 16 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -26 200 12 -22 200 13 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -39 200 14 -37 200 15 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -58 200 31 -55 200 32 minecraft:sand
execute if score #zs room matches 1 run fill -40 200 21 -37 200 22 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -57 200 20 -53 200 22 minecraft:sandstone
execute if score #zs room matches 1 run fill -49 200 11 -48 200 14 minecraft:sand
execute if score #zs room matches 1 run fill -60 208 3 -60 210 5 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 205 7 -60 205 12 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -60 208 15 -60 209 18 minecraft:sandstone
execute if score #zs room matches 1 run fill -59 202 0 -56 204 0 minecraft:terracotta
execute if score #zs room matches 1 run fill -45 201 0 -42 202 0 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -51 208 0 -49 209 0 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 202 39 -60 204 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -60 202 31 -60 202 34 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -60 201 33 -60 202 34 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 203 28 -60 206 30 minecraft:terracotta
execute if score #zs room matches 1 run fill -60 207 21 -60 209 26 minecraft:terracotta
execute if score #zs room matches 1 run fill -59 201 39 -55 202 39 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -55 204 39 -52 204 39 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -43 207 39 -41 210 39 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 206 2 -21 206 2 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -21 203 7 -21 205 12 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -21 207 8 -21 209 8 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -22 205 0 -22 206 0 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -31 205 0 -27 207 0 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -25 203 0 -23 203 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -25 205 0 -22 205 0 minecraft:terracotta
execute if score #zs room matches 1 run fill -27 207 0 -22 210 0 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -39 203 0 -38 205 0 minecraft:terracotta
execute if score #zs room matches 1 run fill -21 202 31 -21 204 32 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -21 201 28 -21 202 28 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -21 205 22 -21 208 27 minecraft:terracotta
execute if score #zs room matches 1 run fill -21 207 20 -21 207 23 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -40 209 39 -38 209 39 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -28 203 39 -28 203 39 minecraft:terracotta
execute if score #zs room matches 1 run fill -38 208 39 -35 210 39 minecraft:sandstone
execute if score #zs room matches 1 run fill -38 204 39 -37 205 39 minecraft:terracotta
execute if score #zs room matches 1 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 1 -41 210 19 minecraft:air
execute if score #zs room matches 1 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 20 -41 210 38 minecraft:air
execute if score #zs room matches 1 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -40 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 1 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -40 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 1 run fill -52 201 1 -51 201 1 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 1 -23 201 1 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 2 -51 201 7 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 2 -29 201 2 minecraft:red_sand
execute if score #zs room matches 1 run fill -25 201 2 -22 201 3 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 3 -30 201 7 minecraft:red_sand
execute if score #zs room matches 1 run fill -26 201 3 -26 201 3 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 4 -50 201 4 minecraft:red_sand
execute if score #zs room matches 1 run fill -27 201 4 -27 201 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 5 -53 201 5 minecraft:red_sand
execute if score #zs room matches 1 run fill -52 201 6 -52 201 8 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 8 -31 201 10 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 11 -32 201 11 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 12 -33 201 17 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 15 -32 201 18 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 16 -35 201 26 minecraft:red_sand
execute if score #zs room matches 1 run fill -31 201 16 -31 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -26 201 16 -23 201 17 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 17 -30 201 23 minecraft:red_sand
execute if score #zs room matches 1 run fill -29 201 18 -24 201 18 minecraft:red_sand
execute if score #zs room matches 1 run fill -29 201 19 -26 201 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -46 201 20 -45 201 23 minecraft:red_sand
execute if score #zs room matches 1 run fill -47 201 21 -47 201 29 minecraft:red_sand
execute if score #zs room matches 1 run fill -48 201 23 -48 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -45 201 24 -45 201 24 minecraft:red_sand
execute if score #zs room matches 1 run fill -44 201 25 -36 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 25 -34 201 26 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 25 -32 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 26 -36 201 27 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 26 -33 201 26 minecraft:red_sand
execute if score #zs room matches 1 run fill -46 201 27 -46 201 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -38 201 27 -38 201 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 28 -37 201 29 minecraft:red_sand
execute if score #zs room matches 1 run fill -45 201 29 -44 201 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 29 -39 201 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -43 201 30 -41 201 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -44 201 31 -43 201 31 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 32 -49 201 32 minecraft:red_sand
execute if score #zs room matches 1 run fill -54 201 1 -53 201 1 minecraft:sandstone
execute if score #zs room matches 1 run fill -54 202 1 -53 202 1 minecraft:red_sand
execute if score #zs room matches 1 run fill -53 201 2 -52 201 4 minecraft:sandstone
execute if score #zs room matches 1 run fill -53 202 2 -52 202 4 minecraft:red_sand
execute if score #zs room matches 1 run fill -28 201 2 -26 201 2 minecraft:sandstone
execute if score #zs room matches 1 run fill -28 202 2 -26 202 2 minecraft:red_sand
execute if score #zs room matches 1 run fill -29 201 3 -27 201 3 minecraft:sandstone
execute if score #zs room matches 1 run fill -29 202 3 -27 202 3 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 4 -54 201 4 minecraft:sandstone
execute if score #zs room matches 1 run fill -59 202 4 -54 202 4 minecraft:red_sand
execute if score #zs room matches 1 run fill -29 201 4 -28 201 17 minecraft:sandstone
execute if score #zs room matches 1 run fill -29 202 4 -28 202 17 minecraft:red_sand
execute if score #zs room matches 1 run fill -52 201 5 -52 201 5 minecraft:sandstone
execute if score #zs room matches 1 run fill -52 202 5 -52 202 5 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 8 -30 201 16 minecraft:sandstone
execute if score #zs room matches 1 run fill -30 202 8 -30 202 16 minecraft:red_sand
execute if score #zs room matches 1 run fill -31 201 11 -31 201 15 minecraft:sandstone
execute if score #zs room matches 1 run fill -31 202 11 -31 202 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 12 -32 201 14 minecraft:sandstone
execute if score #zs room matches 1 run fill -32 202 12 -32 202 14 minecraft:red_sand
execute if score #zs room matches 1 run fill -27 201 16 -27 201 17 minecraft:sandstone
execute if score #zs room matches 1 run fill -27 202 16 -27 202 17 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 18 -33 201 22 minecraft:sandstone
execute if score #zs room matches 1 run fill -34 202 18 -33 202 22 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 19 -32 201 23 minecraft:sandstone
execute if score #zs room matches 1 run fill -32 202 19 -32 202 23 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 23 -34 201 23 minecraft:sandstone
execute if score #zs room matches 1 run fill -34 202 23 -34 202 23 minecraft:red_sand
execute if score #zs room matches 1 run fill -46 201 24 -46 201 26 minecraft:sandstone
execute if score #zs room matches 1 run fill -46 202 24 -46 202 26 minecraft:red_sand
execute if score #zs room matches 1 run fill -45 201 25 -45 201 28 minecraft:sandstone
execute if score #zs room matches 1 run fill -45 202 25 -45 202 28 minecraft:red_sand
execute if score #zs room matches 1 run fill -44 201 26 -38 201 26 minecraft:sandstone
execute if score #zs room matches 1 run fill -44 202 26 -38 202 26 minecraft:red_sand
execute if score #zs room matches 1 run fill -44 201 27 -39 201 28 minecraft:sandstone
execute if score #zs room matches 1 run fill -44 202 27 -39 202 28 minecraft:red_sand
execute if score #zs room matches 1 run fill -43 201 29 -41 201 29 minecraft:sandstone
execute if score #zs room matches 1 run fill -43 202 29 -41 202 29 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 31 -50 201 31 minecraft:sandstone
execute if score #zs room matches 1 run fill -50 202 31 -50 202 31 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 31 -51 201 31 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -51 202 31 -51 202 31 minecraft:red_sand
execute if score #zs room matches 1 run fill -49 201 31 -49 201 31 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -49 202 31 -49 202 31 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 1 -55 202 3 minecraft:sandstone
execute if score #zs room matches 1 run fill -59 203 1 -55 203 3 minecraft:red_sand
execute if score #zs room matches 1 run fill -54 201 2 -54 202 3 minecraft:sandstone
execute if score #zs room matches 1 run fill -54 203 2 -54 203 3 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 26 -49 202 30 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -51 203 26 -49 203 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -48 201 28 -48 202 30 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -48 203 28 -48 203 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -52 201 30 -52 202 30 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -52 203 30 -52 203 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -52 201 26 -52 202 29 minecraft:terracotta
execute if score #zs room matches 1 run fill -52 203 26 -52 203 29 minecraft:red_sand
execute if score #zs room matches 1 run fill -48 201 26 -48 202 27 minecraft:terracotta
execute if score #zs room matches 1 run fill -48 203 26 -48 203 27 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 16 -50 205 16 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -50 206 16 -50 206 16 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 20 -58 205 21 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -59 206 20 -58 206 21 minecraft:red_sand
execute if score #zs room matches 1 run fill -27 201 24 -26 205 25 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -27 206 24 -26 206 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 14 -50 205 15 minecraft:terracotta
execute if score #zs room matches 1 run fill -50 206 14 -50 206 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 15 -51 205 15 minecraft:terracotta
execute if score #zs room matches 1 run fill -51 206 15 -51 206 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -49 201 15 -49 205 15 minecraft:terracotta
execute if score #zs room matches 1 run fill -49 206 15 -49 206 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 17 -58 205 19 minecraft:terracotta
execute if score #zs room matches 1 run fill -59 206 17 -58 206 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 22 -58 205 22 minecraft:terracotta
execute if score #zs room matches 1 run fill -59 206 22 -58 206 22 minecraft:red_sand
execute if score #zs room matches 1 run fill -57 201 26 -56 206 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -57 207 26 -56 207 27 minecraft:red_sand
execute if score #zs room matches 1 run fill -22 201 20 -22 206 23 minecraft:terracotta
execute if score #zs room matches 1 run fill -22 207 20 -22 207 23 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 22 -50 207 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -51 208 22 -50 208 23 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 23 -33 207 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -33 208 23 -33 208 23 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 24 -34 207 24 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -34 208 24 -34 208 24 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 24 -32 207 24 minecraft:terracotta
execute if score #zs room matches 1 run fill -33 208 24 -32 208 24 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 25 -33 207 25 minecraft:terracotta
execute if score #zs room matches 1 run fill -33 208 25 -33 208 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -47 186 0 -40 199 7 minecraft:sandstone
execute if score #zs room matches 1 run fill -41 186 32 -36 199 37 minecraft:sandstone
execute if score #zs room matches 1 run fill -34 186 32 -30 199 37 minecraft:sandstone
execute if score #zs room matches 1 run fill -28 186 32 -21 199 37 minecraft:sandstone
execute if score #zs room matches 1 run fill -46 186 1 -41 186 6 minecraft:sandstone
execute if score #zs room matches 1 run fill -46 187 1 -41 188 6 minecraft:sand
execute if score #zs room matches 1 run fill -46 189 1 -41 201 6 minecraft:air
execute if score #zs room matches 1 run fill -40 186 33 -37 186 36 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 187 33 -37 188 36 minecraft:sand
execute if score #zs room matches 1 run fill -40 189 33 -37 201 36 minecraft:air
execute if score #zs room matches 1 run fill -33 186 33 -31 186 36 minecraft:sandstone
execute if score #zs room matches 1 run fill -33 187 33 -31 188 36 minecraft:sand
execute if score #zs room matches 1 run fill -33 189 33 -31 201 36 minecraft:air
execute if score #zs room matches 1 run fill -27 186 33 -22 186 36 minecraft:sandstone
execute if score #zs room matches 1 run fill -27 187 33 -22 188 36 minecraft:sand
execute if score #zs room matches 2 run fill -27 189 33 -22 201 36 minecraft:air
execute if score #zs room matches 3 positioned -56 201 10 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 4 positioned -29 201 31 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned -35 201 4 run function rlk:room/prop/sd_palm
execute if score #zs room matches 6 positioned -28 203 13 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned -31 201 7 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned -52 202 1 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned -38 201 7 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 9 positioned -46 201 14 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 9 positioned -31 202 19 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned -27 202 9 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned -25 201 29 run function rlk:room/prop/sd_palm
execute if score #zs room matches 9 positioned -28 203 16 run function rlk:room/prop/sd_rock
execute if score #zs room matches 9 positioned -30 201 35 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 9 positioned -48 201 11 run function rlk:room/prop/sd_palm
execute if score #zs room matches 9 positioned -46 201 36 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned -56 201 36 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned -58 201 24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -35 202 21 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -54 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -33 202 10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -34 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -28 201 32 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -52 201 10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -57 201 11 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -34 201 30 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -56 201 8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -58 201 24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -26 201 32 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -37 201 4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -53 201 32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -56 201 37 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -47 201 33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -50 201 21 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -42 203 29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -42 202 25 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -46 201 15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -49 201 12 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -46 201 3 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -53 201 15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 run setblock -59 207 20 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock -58 207 20 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock -57 208 26 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock -57 208 27 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock -51 207 15 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock -50 207 16 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock -33 209 24 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock -22 208 20 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock -22 208 22 minecraft:dead_bush keep
return 10
