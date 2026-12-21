# 구역 건설 (first2_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 19 -41 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 18 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:red_sand
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -40 201 0 -22 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -40 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 3 run fill -40 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 20 -21 200 39 minecraft:red_sand
execute if score #zs room matches 3 run fill -40 201 20 -40 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -21 201 20 -21 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill -39 201 39 -22 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill -39 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -39 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -31 200 12 -28 200 13 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -31 200 37 -28 200 38 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -31 200 9 -30 200 12 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -24 200 12 -22 200 15 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -39 200 33 -38 200 36 minecraft:sand
execute if score #zs room matches 4 run fill -60 208 1 -60 209 2 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -60 202 3 -60 205 5 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -60 207 9 -60 208 9 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -44 203 0 -41 204 0 minecraft:sandstone
execute if score #zs room matches 4 run fill -49 208 0 -47 210 0 minecraft:terracotta
execute if score #zs room matches 4 run fill -44 207 0 -43 208 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -60 209 0 -60 210 0 minecraft:terracotta
execute if score #zs room matches 4 run fill -47 209 19 -42 209 19 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -51 203 19 -49 205 19 minecraft:sandstone
execute if score #zs room matches 4 run fill -54 204 19 -54 207 19 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -21 205 16 -21 208 16 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -21 210 7 -21 210 8 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -21 206 12 -21 206 14 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -21 202 12 -21 203 16 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -28 207 0 -23 210 0 minecraft:sandstone
execute if score #zs room matches 4 run fill -26 209 0 -26 209 0 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -32 207 0 -31 210 0 minecraft:sandstone
execute if score #zs room matches 4 run fill -40 209 35 -40 210 37 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -40 201 28 -40 202 32 minecraft:sandstone
execute if score #zs room matches 4 run fill -40 207 35 -40 208 36 minecraft:terracotta
execute if score #zs room matches 4 run fill -21 202 24 -21 205 25 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -21 209 30 -21 209 33 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill -21 201 21 -21 201 21 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill -32 202 39 -32 202 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -29 202 39 -26 203 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -33 210 39 -33 210 39 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -36 210 39 -36 210 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -27 207 39 -27 208 39 minecraft:sandstone
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 1 -41 210 18 minecraft:air
execute if score #zs room matches 5 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 5 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 5 run fill -53 201 6 -47 201 12 minecraft:red_sand
execute if score #zs room matches 5 run fill -54 201 8 -54 201 10 minecraft:red_sand
execute if score #zs room matches 5 run fill -46 201 8 -46 201 10 minecraft:red_sand
execute if score #zs room matches 5 run fill -43 201 11 -37 201 11 minecraft:red_sand
execute if score #zs room matches 5 run fill -44 201 12 -43 201 12 minecraft:red_sand
execute if score #zs room matches 5 run fill -39 201 12 -36 201 12 minecraft:red_sand
execute if score #zs room matches 5 run fill -51 201 13 -49 201 13 minecraft:red_sand
execute if score #zs room matches 5 run fill -45 201 13 -44 201 13 minecraft:red_sand
execute if score #zs room matches 5 run fill -38 201 13 -35 201 13 minecraft:red_sand
execute if score #zs room matches 5 run fill -45 201 14 -45 201 17 minecraft:red_sand
execute if score #zs room matches 5 run fill -35 201 14 -35 201 17 minecraft:red_sand
execute if score #zs room matches 5 run fill -37 201 16 -36 201 18 minecraft:red_sand
execute if score #zs room matches 5 run fill -44 201 17 -44 201 18 minecraft:red_sand
execute if score #zs room matches 5 run fill -38 201 17 -38 201 19 minecraft:red_sand
execute if score #zs room matches 5 run fill -30 201 17 -26 201 17 minecraft:red_sand
execute if score #zs room matches 5 run fill -43 201 18 -43 201 18 minecraft:red_sand
execute if score #zs room matches 5 run fill -39 201 18 -39 201 19 minecraft:red_sand
execute if score #zs room matches 5 run fill -31 201 18 -31 201 18 minecraft:red_sand
execute if score #zs room matches 5 run fill -25 201 18 -25 201 18 minecraft:red_sand
execute if score #zs room matches 5 run fill -40 201 19 -40 201 19 minecraft:red_sand
execute if score #zs room matches 5 run fill -37 201 19 -37 201 19 minecraft:red_sand
execute if score #zs room matches 5 run fill -32 201 19 -32 201 23 minecraft:red_sand
execute if score #zs room matches 5 run fill -24 201 19 -24 201 23 minecraft:red_sand
execute if score #zs room matches 5 run fill -31 201 24 -31 201 24 minecraft:red_sand
execute if score #zs room matches 5 run fill -25 201 24 -25 201 24 minecraft:red_sand
execute if score #zs room matches 5 run fill -30 201 25 -26 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill -42 201 12 -40 201 18 minecraft:sandstone
execute if score #zs room matches 5 run fill -42 202 12 -40 202 18 minecraft:red_sand
execute if score #zs room matches 5 run fill -43 201 13 -43 201 17 minecraft:sandstone
execute if score #zs room matches 5 run fill -43 202 13 -43 202 17 minecraft:red_sand
execute if score #zs room matches 5 run fill -39 201 13 -39 201 17 minecraft:sandstone
execute if score #zs room matches 5 run fill -39 202 13 -39 202 17 minecraft:red_sand
execute if score #zs room matches 5 run fill -44 201 14 -44 201 16 minecraft:sandstone
execute if score #zs room matches 5 run fill -44 202 14 -44 202 16 minecraft:red_sand
execute if score #zs room matches 5 run fill -38 201 14 -38 201 16 minecraft:sandstone
execute if score #zs room matches 5 run fill -38 202 14 -38 202 16 minecraft:red_sand
execute if score #zs room matches 5 run fill -30 201 18 -26 201 18 minecraft:sandstone
execute if score #zs room matches 5 run fill -30 202 18 -26 202 18 minecraft:red_sand
execute if score #zs room matches 5 run fill -31 201 19 -30 201 19 minecraft:sandstone
execute if score #zs room matches 5 run fill -31 202 19 -30 202 19 minecraft:red_sand
execute if score #zs room matches 5 run fill -26 201 19 -25 201 19 minecraft:sandstone
execute if score #zs room matches 5 run fill -26 202 19 -25 202 19 minecraft:red_sand
execute if score #zs room matches 5 run fill -31 201 20 -31 201 23 minecraft:sandstone
execute if score #zs room matches 5 run fill -31 202 20 -31 202 23 minecraft:red_sand
execute if score #zs room matches 5 run fill -25 201 20 -25 201 23 minecraft:sandstone
execute if score #zs room matches 5 run fill -25 202 20 -25 202 23 minecraft:red_sand
execute if score #zs room matches 5 run fill -30 201 23 -30 201 24 minecraft:sandstone
execute if score #zs room matches 5 run fill -30 202 23 -30 202 24 minecraft:red_sand
execute if score #zs room matches 5 run fill -26 201 23 -26 201 24 minecraft:sandstone
execute if score #zs room matches 5 run fill -26 202 23 -26 202 24 minecraft:red_sand
execute if score #zs room matches 5 run fill -29 201 24 -27 201 24 minecraft:sandstone
execute if score #zs room matches 5 run fill -29 202 24 -27 202 24 minecraft:red_sand
execute if score #zs room matches 5 run fill -29 201 19 -27 202 23 minecraft:sandstone
execute if score #zs room matches 5 run fill -29 203 19 -27 203 23 minecraft:red_sand
execute if score #zs room matches 5 run fill -30 201 20 -30 202 22 minecraft:sandstone
execute if score #zs room matches 5 run fill -30 203 20 -30 203 22 minecraft:red_sand
execute if score #zs room matches 5 run fill -26 201 20 -26 202 22 minecraft:sandstone
execute if score #zs room matches 5 run fill -26 203 20 -26 203 22 minecraft:red_sand
execute if score #zs room matches 5 run fill -40 201 1 -37 205 1 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -40 206 1 -37 206 1 minecraft:red_sand
execute if score #zs room matches 5 run fill -59 201 5 -59 206 7 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -59 207 5 -59 207 7 minecraft:red_sand
execute if score #zs room matches 5 run fill -37 201 8 -37 206 10 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -37 207 8 -37 207 10 minecraft:red_sand
execute if score #zs room matches 5 run fill -38 201 9 -38 206 9 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -38 207 9 -38 207 9 minecraft:red_sand
execute if score #zs room matches 5 run fill -36 201 9 -36 206 9 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -36 207 9 -36 207 9 minecraft:red_sand
execute if score #zs room matches 5 run fill -55 201 13 -55 206 15 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -55 207 13 -55 207 15 minecraft:red_sand
execute if score #zs room matches 5 run fill -56 201 14 -56 206 14 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -56 207 14 -56 207 14 minecraft:red_sand
execute if score #zs room matches 5 run fill -54 201 14 -54 206 14 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -54 207 14 -54 207 14 minecraft:red_sand
execute if score #zs room matches 5 run fill -39 201 22 -39 206 25 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -39 207 22 -39 207 25 minecraft:red_sand
execute if score #zs room matches 5 run fill -59 201 8 -59 206 8 minecraft:terracotta
execute if score #zs room matches 5 run fill -59 207 8 -59 207 8 minecraft:red_sand
execute if score #zs room matches 5 run fill -39 201 26 -39 206 26 minecraft:terracotta
execute if score #zs room matches 5 run fill -39 207 26 -39 207 26 minecraft:red_sand
execute if score #zs room matches 5 run fill -37 201 14 -37 207 15 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -37 208 14 -37 208 15 minecraft:red_sand
execute if score #zs room matches 5 run fill -36 201 14 -36 207 15 minecraft:terracotta
execute if score #zs room matches 5 run fill -36 208 14 -36 208 15 minecraft:red_sand
execute if score #zs room matches 5 positioned -45 201 8 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned -29 201 26 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned -42 201 9 run function rlk:room/prop/sd_pots
execute if score #zs room matches 5 positioned -26 201 1 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned -39 201 38 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned -50 202 10 run function rlk:room/prop/sd_pots
execute if score #zs room matches 5 positioned -23 201 32 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned -31 201 32 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned -35 201 28 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 5 positioned -46 201 11 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 5 positioned -35 201 20 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned -37 201 21 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -28 204 22 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -22 201 4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -33 201 22 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -49 201 18 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -30 201 32 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -36 201 29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -52 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -22 201 37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -36 201 26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -30 203 19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -56 201 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -25 201 30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -36 201 5 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -51 201 16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -25 201 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -28 204 21 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -44 203 16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -30 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 run setblock -59 208 6 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -54 208 14 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -39 207 1 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -39 208 22 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -39 208 24 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -39 208 25 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -39 208 26 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -38 208 9 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -37 208 9 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -37 208 10 minecraft:dead_bush keep
return 6
