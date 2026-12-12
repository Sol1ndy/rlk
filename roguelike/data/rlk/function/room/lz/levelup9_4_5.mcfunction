# 구역 건설 (levelup9_4, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill 20 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:red_sand
execute if score #zs room matches 3 run fill 20 201 -40 20 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 21 201 -21 38 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 21 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 29 200 -43 33 200 -42 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 27 200 -54 29 200 -53 minecraft:sandstone
execute if score #zs room matches 3 run fill 30 200 -35 34 200 -32 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 26 200 -26 30 200 -24 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 34 200 -41 37 200 -40 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 32 200 -57 33 200 -56 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 6 200 -45 10 200 -44 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 0 201 -46 0 201 -45 minecraft:chiseled_sandstone
execute if score #zs room matches 3 run fill 0 205 -52 0 207 -51 minecraft:terracotta
execute if score #zs room matches 3 run fill 0 206 -60 0 207 -59 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 13 209 -60 13 210 -60 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 19 201 -60 19 201 -60 minecraft:sandstone
execute if score #zs room matches 3 run fill 5 204 -41 5 206 -41 minecraft:sandstone
execute if score #zs room matches 3 run fill 5 206 -41 5 206 -41 minecraft:chiseled_sandstone
execute if score #zs room matches 3 run fill 39 206 -53 39 209 -53 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 39 201 -60 39 201 -59 minecraft:terracotta
execute if score #zs room matches 3 run fill 39 202 -45 39 202 -42 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 39 201 -55 39 202 -54 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 39 209 -57 39 210 -52 minecraft:sandstone
execute if score #zs room matches 3 run fill 22 207 -60 23 209 -60 minecraft:sandstone
execute if score #zs room matches 3 run fill 33 202 -60 36 203 -60 minecraft:sandstone
execute if score #zs room matches 3 run fill 20 210 -21 20 210 -21 minecraft:sandstone
execute if score #zs room matches 3 run fill 20 205 -40 20 207 -37 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 20 204 -36 20 206 -36 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 39 209 -32 39 210 -32 minecraft:sandstone
execute if score #zs room matches 3 run fill 39 201 -33 39 203 -32 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 39 203 -38 39 204 -34 minecraft:sandstone
execute if score #zs room matches 3 run fill 39 207 -29 39 209 -28 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 39 201 -26 39 203 -26 minecraft:terracotta
execute if score #zs room matches 3 run fill 22 209 -21 27 210 -21 minecraft:sandstone
execute if score #zs room matches 3 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 3 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 3 run fill 24 201 -59 25 201 -58 minecraft:red_sand
execute if score #zs room matches 3 run fill 20 201 -58 23 201 -58 minecraft:red_sand
execute if score #zs room matches 3 run fill 26 201 -58 26 201 -55 minecraft:red_sand
execute if score #zs room matches 3 run fill 19 201 -57 20 201 -46 minecraft:red_sand
execute if score #zs room matches 3 run fill 27 201 -57 27 201 -55 minecraft:red_sand
execute if score #zs room matches 3 run fill 14 201 -55 16 201 -53 minecraft:red_sand
execute if score #zs room matches 3 run fill 12 201 -54 13 201 -49 minecraft:red_sand
execute if score #zs room matches 3 run fill 17 201 -54 18 201 -44 minecraft:red_sand
execute if score #zs room matches 3 run fill 25 201 -54 25 201 -51 minecraft:red_sand
execute if score #zs room matches 3 run fill 11 201 -53 11 201 -49 minecraft:red_sand
execute if score #zs room matches 3 run fill 10 201 -52 10 201 -49 minecraft:red_sand
execute if score #zs room matches 3 run fill 16 201 -52 16 201 -43 minecraft:red_sand
execute if score #zs room matches 3 run fill 21 201 -52 24 201 -51 minecraft:red_sand
execute if score #zs room matches 3 run fill 9 201 -50 9 201 -49 minecraft:red_sand
execute if score #zs room matches 3 run fill 14 201 -50 15 201 -49 minecraft:red_sand
execute if score #zs room matches 3 run fill 21 201 -50 21 201 -48 minecraft:red_sand
execute if score #zs room matches 3 run fill 19 201 -45 19 201 -45 minecraft:red_sand
execute if score #zs room matches 3 run fill 28 201 -33 29 201 -32 minecraft:red_sand
execute if score #zs room matches 3 run fill 28 201 -31 28 201 -27 minecraft:red_sand
execute if score #zs room matches 3 run fill 30 201 -31 38 201 -31 minecraft:red_sand
execute if score #zs room matches 3 run fill 38 201 -30 38 201 -25 minecraft:red_sand
execute if score #zs room matches 3 run fill 29 201 -27 35 201 -27 minecraft:red_sand
execute if score #zs room matches 3 run fill 36 201 -26 36 201 -23 minecraft:red_sand
execute if score #zs room matches 3 run fill 37 201 -25 37 201 -23 minecraft:red_sand
execute if score #zs room matches 3 run fill 21 201 -57 25 201 -57 minecraft:sandstone
execute if score #zs room matches 3 run fill 21 202 -57 25 202 -57 minecraft:red_sand
execute if score #zs room matches 3 run fill 21 201 -56 21 201 -53 minecraft:sandstone
execute if score #zs room matches 3 run fill 21 202 -56 21 202 -53 minecraft:red_sand
execute if score #zs room matches 3 run fill 24 201 -56 25 201 -55 minecraft:sandstone
execute if score #zs room matches 3 run fill 24 202 -56 25 202 -55 minecraft:red_sand
execute if score #zs room matches 3 run fill 22 201 -54 24 201 -53 minecraft:sandstone
execute if score #zs room matches 3 run fill 22 202 -54 24 202 -53 minecraft:red_sand
execute if score #zs room matches 3 run fill 29 201 -31 29 201 -28 minecraft:sandstone
execute if score #zs room matches 3 run fill 29 202 -31 29 202 -28 minecraft:red_sand
execute if score #zs room matches 3 run fill 30 201 -30 30 201 -30 minecraft:sandstone
execute if score #zs room matches 3 run fill 30 202 -30 30 202 -30 minecraft:red_sand
execute if score #zs room matches 3 run fill 33 201 -30 37 201 -30 minecraft:sandstone
execute if score #zs room matches 3 run fill 33 202 -30 37 202 -30 minecraft:red_sand
execute if score #zs room matches 3 run fill 36 201 -29 37 201 -27 minecraft:sandstone
execute if score #zs room matches 3 run fill 36 202 -29 37 202 -27 minecraft:red_sand
execute if score #zs room matches 3 run fill 30 201 -28 35 201 -28 minecraft:sandstone
execute if score #zs room matches 3 run fill 30 202 -28 35 202 -28 minecraft:red_sand
execute if score #zs room matches 3 run fill 37 201 -26 37 201 -26 minecraft:sandstone
execute if score #zs room matches 3 run fill 37 202 -26 37 202 -26 minecraft:red_sand
execute if score #zs room matches 3 run fill 30 201 -29 30 202 -29 minecraft:sandstone
execute if score #zs room matches 3 run fill 30 203 -29 30 203 -29 minecraft:red_sand
execute if score #zs room matches 3 run fill 33 201 -29 35 202 -29 minecraft:sandstone
execute if score #zs room matches 3 run fill 33 203 -29 35 203 -29 minecraft:red_sand
execute if score #zs room matches 3 run fill 21 201 -59 23 207 -59 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 21 208 -59 23 208 -59 minecraft:red_sand
execute if score #zs room matches 3 run fill 15 201 -52 15 207 -51 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 15 208 -52 15 208 -51 minecraft:red_sand
execute if score #zs room matches 3 run fill 31 201 -30 32 207 -29 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 31 208 -30 32 208 -29 minecraft:red_sand
execute if score #zs room matches 3 run fill 18 201 -59 20 207 -59 minecraft:terracotta
execute if score #zs room matches 3 run fill 18 208 -59 20 208 -59 minecraft:red_sand
execute if score #zs room matches 3 run fill 22 201 -56 23 207 -55 minecraft:terracotta
execute if score #zs room matches 3 run fill 22 208 -56 23 208 -55 minecraft:red_sand
execute if score #zs room matches 3 run fill 14 201 -52 14 207 -51 minecraft:terracotta
execute if score #zs room matches 3 run fill 14 208 -52 14 208 -51 minecraft:red_sand
execute if score #zs room matches 3 run fill 31 186 -40 36 199 -33 minecraft:sandstone
execute if score #zs room matches 3 run fill 20 186 -39 26 199 -35 minecraft:sandstone
execute if score #zs room matches 3 run fill 28 186 -39 32 199 -35 minecraft:sandstone
execute if score #zs room matches 3 run fill 35 186 -39 39 199 -35 minecraft:sandstone
execute if score #zs room matches 3 run fill 32 186 -39 35 186 -34 minecraft:sandstone
execute if score #zs room matches 3 run fill 32 187 -39 35 188 -34 minecraft:sand
execute if score #zs room matches 3 run fill 32 189 -39 35 201 -34 minecraft:air
execute if score #zs room matches 3 run fill 21 186 -38 25 186 -36 minecraft:sandstone
execute if score #zs room matches 3 run fill 21 187 -38 25 188 -36 minecraft:sand
execute if score #zs room matches 3 run fill 21 189 -38 25 201 -36 minecraft:air
execute if score #zs room matches 3 run fill 29 186 -38 31 186 -36 minecraft:sandstone
execute if score #zs room matches 3 run fill 29 187 -38 31 188 -36 minecraft:sand
execute if score #zs room matches 3 run fill 29 189 -38 31 201 -36 minecraft:air
execute if score #zs room matches 3 run fill 36 186 -38 38 186 -36 minecraft:sandstone
execute if score #zs room matches 3 run fill 36 187 -38 38 188 -36 minecraft:sand
execute if score #zs room matches 4 run fill 36 189 -38 38 201 -36 minecraft:air
execute if score #zs room matches 5 positioned 21 201 -33 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 6 positioned 12 202 -54 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned 26 201 -41 run function rlk:room/prop/sd_pots
execute if score #zs room matches 7 positioned 25 201 -27 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned 35 201 -54 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned 3 201 -42 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned 15 202 -55 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned 24 201 -45 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned 10 201 -43 run function rlk:room/prop/sd_rock
execute if score #zs room matches 7 positioned 28 201 -45 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned 31 201 -33 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 7 positioned 35 201 -44 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 22 201 -47 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 18 201 -42 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 13 201 -59 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 28 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 35 201 -54 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 4 201 -51 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 28 202 -28 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 15 201 -47 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 9 201 -55 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 7 201 -55 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 36 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 1 201 -57 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 21 203 -55 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 25 201 -29 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 run setblock 18 209 -59 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 22 209 -59 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 23 209 -56 minecraft:dead_bush keep
return 8
