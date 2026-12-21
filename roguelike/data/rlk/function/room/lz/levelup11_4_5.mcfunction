# 구역 건설 (levelup11_4, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 20 -41 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 39 -41 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 21 -41 208 38 minecraft:air
execute if score #zs room matches 1 run fill -59 209 21 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:red_sand
execute if score #zs room matches 2 run fill -40 201 0 -40 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -39 201 0 -22 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -39 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 3 run fill -39 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 20 -21 200 39 minecraft:red_sand
execute if score #zs room matches 3 run fill -21 201 20 -21 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -40 201 39 -22 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill -40 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -40 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -37 200 7 -35 200 10 minecraft:sand
execute if score #zs room matches 4 run fill -28 200 31 -27 200 32 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill -35 200 9 -34 200 12 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -38 200 10 -35 200 13 minecraft:sand
execute if score #zs room matches 4 run fill -39 200 13 -35 200 15 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -26 200 15 -24 200 18 minecraft:sandstone
execute if score #zs room matches 4 run fill -60 204 27 -60 207 32 minecraft:sandstone
execute if score #zs room matches 4 run fill -60 208 20 -60 208 25 minecraft:terracotta
execute if score #zs room matches 4 run fill -60 202 21 -60 204 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -60 205 35 -60 207 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -60 205 29 -60 207 31 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -58 208 20 -53 210 20 minecraft:sandstone
execute if score #zs room matches 4 run fill -59 210 20 -59 210 20 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -56 201 20 -55 202 20 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill -55 206 20 -53 206 20 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -56 202 20 -55 204 20 minecraft:sandstone
execute if score #zs room matches 4 run fill -55 201 20 -52 203 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -46 203 39 -41 204 39 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -54 207 39 -54 209 39 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -53 204 39 -48 204 39 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -40 204 4 -40 204 8 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -40 202 1 -40 205 4 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -40 202 0 -40 204 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -21 208 6 -21 208 6 minecraft:terracotta
execute if score #zs room matches 4 run fill -21 207 8 -21 208 10 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -21 204 9 -21 204 14 minecraft:terracotta
execute if score #zs room matches 4 run fill -21 201 13 -21 202 17 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -21 202 4 -21 204 6 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -35 201 0 -30 201 0 minecraft:terracotta
execute if score #zs room matches 4 run fill -38 208 0 -37 210 0 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -35 202 0 -34 204 0 minecraft:sandstone
execute if score #zs room matches 4 run fill -21 201 32 -21 201 35 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -21 201 22 -21 202 27 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -21 201 24 -21 202 29 minecraft:terracotta
execute if score #zs room matches 4 run fill -36 208 39 -33 209 39 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill -37 208 39 -35 208 39 minecraft:sandstone
execute if score #zs room matches 4 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 20 -41 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 21 -41 210 38 minecraft:air
execute if score #zs room matches 4 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 4 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 4 run fill -31 201 1 -31 201 3 minecraft:red_sand
execute if score #zs room matches 4 run fill -23 201 1 -23 201 3 minecraft:red_sand
execute if score #zs room matches 4 run fill -30 201 3 -30 201 4 minecraft:red_sand
execute if score #zs room matches 4 run fill -24 201 3 -24 201 4 minecraft:red_sand
execute if score #zs room matches 4 run fill -29 201 4 -29 201 5 minecraft:red_sand
execute if score #zs room matches 4 run fill -25 201 4 -25 201 5 minecraft:red_sand
execute if score #zs room matches 4 run fill -28 201 5 -26 201 5 minecraft:red_sand
execute if score #zs room matches 4 run fill -37 201 19 -33 201 21 minecraft:red_sand
execute if score #zs room matches 4 run fill -38 201 20 -38 201 26 minecraft:red_sand
execute if score #zs room matches 4 run fill -32 201 20 -32 201 25 minecraft:red_sand
execute if score #zs room matches 4 run fill -52 201 21 -44 201 21 minecraft:red_sand
execute if score #zs room matches 5 run fill -39 201 21 -39 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill -31 201 21 -31 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill -26 201 21 -24 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill -53 201 22 -51 201 22 minecraft:red_sand
execute if score #zs room matches 5 run fill -45 201 22 -43 201 22 minecraft:red_sand
execute if score #zs room matches 5 run fill -37 201 22 -37 201 22 minecraft:red_sand
execute if score #zs room matches 5 run fill -35 201 22 -33 201 22 minecraft:red_sand
execute if score #zs room matches 5 run fill -28 201 22 -27 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill -23 201 22 -22 201 22 minecraft:red_sand
execute if score #zs room matches 5 run fill -54 201 23 -52 201 23 minecraft:red_sand
execute if score #zs room matches 5 run fill -44 201 23 -42 201 23 minecraft:red_sand
execute if score #zs room matches 5 run fill -34 201 23 -33 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill -23 201 23 -23 201 28 minecraft:red_sand
execute if score #zs room matches 5 run fill -54 201 24 -53 201 29 minecraft:red_sand
execute if score #zs room matches 5 run fill -43 201 24 -42 201 29 minecraft:red_sand
execute if score #zs room matches 5 run fill -37 201 24 -37 201 27 minecraft:red_sand
execute if score #zs room matches 5 run fill -35 201 24 -35 201 27 minecraft:red_sand
execute if score #zs room matches 5 run fill -29 201 24 -29 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill -36 201 25 -36 201 27 minecraft:red_sand
execute if score #zs room matches 5 run fill -25 201 26 -24 201 29 minecraft:red_sand
execute if score #zs room matches 5 run fill -22 201 28 -22 201 28 minecraft:red_sand
execute if score #zs room matches 5 run fill -52 201 29 -52 201 31 minecraft:red_sand
execute if score #zs room matches 5 run fill -44 201 29 -44 201 31 minecraft:red_sand
execute if score #zs room matches 5 run fill -53 201 30 -53 201 30 minecraft:red_sand
execute if score #zs room matches 5 run fill -51 201 30 -51 201 32 minecraft:red_sand
execute if score #zs room matches 5 run fill -45 201 30 -45 201 32 minecraft:red_sand
execute if score #zs room matches 5 run fill -43 201 30 -43 201 30 minecraft:red_sand
execute if score #zs room matches 5 run fill -50 201 31 -46 201 32 minecraft:red_sand
execute if score #zs room matches 5 run fill -42 201 33 -40 201 33 minecraft:red_sand
execute if score #zs room matches 5 run fill -43 201 34 -43 201 34 minecraft:red_sand
execute if score #zs room matches 5 run fill -39 201 34 -39 201 34 minecraft:red_sand
execute if score #zs room matches 5 run fill -44 201 35 -44 201 35 minecraft:red_sand
execute if score #zs room matches 5 run fill -38 201 35 -38 201 35 minecraft:red_sand
execute if score #zs room matches 5 run fill -45 201 36 -45 201 38 minecraft:red_sand
execute if score #zs room matches 5 run fill -37 201 36 -37 201 38 minecraft:red_sand
execute if score #zs room matches 5 run fill -30 201 1 -24 201 2 minecraft:sandstone
execute if score #zs room matches 5 run fill -30 202 1 -24 202 2 minecraft:red_sand
execute if score #zs room matches 5 run fill -29 201 3 -25 201 3 minecraft:sandstone
execute if score #zs room matches 5 run fill -29 202 3 -25 202 3 minecraft:red_sand
execute if score #zs room matches 5 run fill -28 201 4 -26 201 4 minecraft:sandstone
execute if score #zs room matches 5 run fill -28 202 4 -26 202 4 minecraft:red_sand
execute if score #zs room matches 5 run fill -50 201 22 -46 201 30 minecraft:sandstone
execute if score #zs room matches 5 run fill -50 202 22 -46 202 30 minecraft:red_sand
execute if score #zs room matches 5 run fill -51 201 23 -51 201 29 minecraft:sandstone
execute if score #zs room matches 5 run fill -51 202 23 -51 202 29 minecraft:red_sand
execute if score #zs room matches 5 run fill -45 201 23 -45 201 29 minecraft:sandstone
execute if score #zs room matches 5 run fill -45 202 23 -45 202 29 minecraft:red_sand
execute if score #zs room matches 5 run fill -52 201 24 -52 201 28 minecraft:sandstone
execute if score #zs room matches 5 run fill -52 202 24 -52 202 28 minecraft:red_sand
execute if score #zs room matches 5 run fill -44 201 24 -44 201 28 minecraft:sandstone
execute if score #zs room matches 5 run fill -44 202 24 -44 202 28 minecraft:red_sand
execute if score #zs room matches 5 run fill -42 201 34 -40 201 34 minecraft:sandstone
execute if score #zs room matches 5 run fill -42 202 34 -40 202 34 minecraft:red_sand
execute if score #zs room matches 5 run fill -43 201 35 -42 201 35 minecraft:sandstone
execute if score #zs room matches 5 run fill -43 202 35 -42 202 35 minecraft:red_sand
execute if score #zs room matches 5 run fill -40 201 35 -39 201 35 minecraft:sandstone
execute if score #zs room matches 5 run fill -40 202 35 -39 202 35 minecraft:red_sand
execute if score #zs room matches 5 run fill -44 201 36 -43 201 36 minecraft:sandstone
execute if score #zs room matches 5 run fill -44 202 36 -43 202 36 minecraft:red_sand
execute if score #zs room matches 5 run fill -39 201 36 -38 201 36 minecraft:sandstone
execute if score #zs room matches 5 run fill -39 202 36 -38 202 36 minecraft:red_sand
execute if score #zs room matches 5 run fill -38 201 37 -38 201 38 minecraft:sandstone
execute if score #zs room matches 5 run fill -38 202 37 -38 202 38 minecraft:red_sand
execute if score #zs room matches 5 run fill -39 201 38 -39 201 38 minecraft:sandstone
execute if score #zs room matches 5 run fill -39 202 38 -39 202 38 minecraft:red_sand
execute if score #zs room matches 5 run fill -41 201 35 -41 202 36 minecraft:sandstone
execute if score #zs room matches 5 run fill -41 203 35 -41 203 36 minecraft:red_sand
execute if score #zs room matches 5 run fill -42 201 36 -42 202 36 minecraft:sandstone
execute if score #zs room matches 5 run fill -42 203 36 -42 203 36 minecraft:red_sand
execute if score #zs room matches 5 run fill -40 201 36 -40 202 38 minecraft:sandstone
execute if score #zs room matches 5 run fill -40 203 36 -40 203 38 minecraft:red_sand
execute if score #zs room matches 5 run fill -39 201 37 -39 202 37 minecraft:sandstone
execute if score #zs room matches 5 run fill -39 203 37 -39 203 37 minecraft:red_sand
execute if score #zs room matches 5 run fill -33 201 3 -32 206 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -33 207 3 -32 207 4 minecraft:red_sand
execute if score #zs room matches 5 run fill -37 201 23 -37 206 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -37 207 23 -37 207 23 minecraft:red_sand
execute if score #zs room matches 5 run fill -36 201 24 -36 206 24 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -36 207 24 -36 207 24 minecraft:red_sand
execute if score #zs room matches 5 run fill -36 201 22 -36 206 23 minecraft:terracotta
execute if score #zs room matches 5 run fill -36 207 22 -36 207 23 minecraft:red_sand
execute if score #zs room matches 5 run fill -35 201 23 -35 206 23 minecraft:terracotta
execute if score #zs room matches 5 run fill -35 207 23 -35 207 23 minecraft:red_sand
execute if score #zs room matches 5 run fill -22 201 24 -22 207 27 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -22 208 24 -22 208 27 minecraft:red_sand
execute if score #zs room matches 5 run fill -56 201 28 -56 207 30 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -56 208 28 -56 208 30 minecraft:red_sand
execute if score #zs room matches 5 run fill -57 201 29 -57 207 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -57 208 29 -57 208 29 minecraft:red_sand
execute if score #zs room matches 5 run fill -55 201 29 -55 207 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -55 208 29 -55 208 29 minecraft:red_sand
execute if score #zs room matches 5 run fill -42 201 37 -41 207 38 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -42 208 37 -41 208 38 minecraft:red_sand
execute if score #zs room matches 5 run fill -44 201 38 -43 207 38 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -44 208 38 -43 208 38 minecraft:red_sand
execute if score #zs room matches 5 run fill -22 201 23 -22 207 23 minecraft:terracotta
execute if score #zs room matches 5 run fill -22 208 23 -22 208 23 minecraft:red_sand
execute if score #zs room matches 5 run fill -47 201 33 -47 207 35 minecraft:terracotta
execute if score #zs room matches 5 run fill -47 208 33 -47 208 35 minecraft:red_sand
execute if score #zs room matches 5 run fill -48 201 34 -48 207 34 minecraft:terracotta
execute if score #zs room matches 5 run fill -48 208 34 -48 208 34 minecraft:red_sand
execute if score #zs room matches 5 run fill -46 201 34 -46 207 34 minecraft:terracotta
execute if score #zs room matches 5 run fill -46 208 34 -46 208 34 minecraft:red_sand
execute if score #zs room matches 5 run fill -44 201 37 -43 207 37 minecraft:terracotta
execute if score #zs room matches 5 run fill -44 208 37 -43 208 37 minecraft:red_sand
execute if score #zs room matches 5 positioned -59 201 25 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 5 positioned -55 201 36 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned -37 201 18 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 5 positioned -54 202 25 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned -27 201 8 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned -28 201 21 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned -37 201 32 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned -54 201 21 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned -47 203 26 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned -25 201 17 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 5 positioned -27 203 1 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 5 positioned -33 201 10 run function rlk:room/prop/sd_pots
execute if score #zs room matches 5 positioned -49 202 21 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -35 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -45 203 26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -34 201 5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -34 201 31 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -25 202 26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -24 201 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -42 201 21 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -25 201 20 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -54 201 34 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -26 201 11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -38 201 28 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -28 202 5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -37 201 33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -22 201 36 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -29 201 35 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -44 203 27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -37 202 20 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -32 201 26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -40 201 20 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -29 202 25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 run setblock -56 209 30 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -55 209 29 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -47 209 33 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -47 209 34 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -46 209 34 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -44 209 38 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -43 209 37 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -41 209 37 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -41 209 38 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -35 208 23 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -33 208 4 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -32 208 4 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -22 209 25 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -22 209 27 minecraft:dead_bush keep
return 6
