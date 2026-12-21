# 구역 건설 (levelup5_3, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 1 -42 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -42 209 19 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 39 -41 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 20 -41 208 38 minecraft:air
execute if score #zs room matches 1 run fill -59 209 20 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill -21 201 20 -21 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 201 20 -22 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 201 39 -22 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 1 run fill -40 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -24 200 35 -23 200 37 minecraft:sand
execute if score #zs room matches 1 run fill -47 200 34 -45 200 35 minecraft:sand
execute if score #zs room matches 1 run fill -31 200 34 -27 200 35 minecraft:sandstone
execute if score #zs room matches 1 run fill -27 200 31 -23 200 34 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -48 200 36 -44 200 37 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -44 200 35 -40 200 37 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 207 4 -60 207 8 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 202 14 -60 204 17 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -60 203 7 -60 205 12 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 208 14 -60 210 14 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 206 0 -60 208 2 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -60 206 13 -60 206 14 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -41 209 16 -41 210 17 minecraft:terracotta
execute if score #zs room matches 1 run fill -41 201 11 -41 204 13 minecraft:sandstone
execute if score #zs room matches 1 run fill -41 203 8 -41 204 10 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -41 208 0 -41 210 2 minecraft:sandstone
execute if score #zs room matches 1 run fill -41 204 16 -41 206 17 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -41 201 4 -41 203 7 minecraft:sandstone
execute if score #zs room matches 1 run fill -49 201 0 -46 201 0 minecraft:sandstone
execute if score #zs room matches 1 run fill -51 203 0 -51 206 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -45 203 0 -44 204 0 minecraft:sandstone
execute if score #zs room matches 1 run fill -54 207 0 -50 210 0 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -51 201 0 -48 201 0 minecraft:sandstone
execute if score #zs room matches 1 run fill -53 201 0 -52 202 0 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 204 37 -60 205 38 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -60 206 39 -60 208 39 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 206 30 -60 209 33 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -60 208 25 -60 210 29 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -60 208 34 -60 208 35 minecraft:sandstone
execute if score #zs room matches 1 run fill -56 207 39 -52 208 39 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -55 202 39 -55 202 39 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -52 204 39 -50 205 39 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -46 205 39 -44 208 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -49 209 39 -46 210 39 minecraft:terracotta
execute if score #zs room matches 1 run fill -48 203 39 -44 204 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -21 209 22 -21 210 27 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -21 209 27 -21 209 30 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -21 209 28 -21 209 33 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 205 33 -21 205 38 minecraft:terracotta
execute if score #zs room matches 1 run fill -34 210 20 -30 210 20 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -29 209 20 -26 210 20 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -21 206 20 -21 206 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -24 205 20 -23 208 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -40 202 39 -35 202 39 minecraft:sandstone
execute if score #zs room matches 1 run fill -39 201 39 -39 201 39 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -29 206 39 -26 208 39 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -39 204 39 -34 204 39 minecraft:sandstone
execute if score #zs room matches 1 run fill -34 203 39 -33 204 39 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 0 -42 210 0 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 1 -42 210 19 minecraft:air
execute if score #zs room matches 1 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 20 -41 210 38 minecraft:air
execute if score #zs room matches 1 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -40 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -40 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 1 run fill -57 201 11 -57 201 11 minecraft:red_sand
execute if score #zs room matches 1 run fill -52 201 13 -52 201 20 minecraft:red_sand
execute if score #zs room matches 1 run fill -58 201 20 -53 201 20 minecraft:red_sand
execute if score #zs room matches 1 run fill -57 201 21 -56 201 21 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 21 -47 201 21 minecraft:red_sand
execute if score #zs room matches 1 run fill -56 201 22 -55 201 22 minecraft:red_sand
execute if score #zs room matches 1 run fill -48 201 22 -48 201 22 minecraft:red_sand
execute if score #zs room matches 1 run fill -43 201 22 -39 201 23 minecraft:red_sand
execute if score #zs room matches 1 run fill -55 201 23 -51 201 23 minecraft:red_sand
execute if score #zs room matches 1 run fill -44 201 23 -44 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -38 201 23 -38 201 23 minecraft:red_sand
execute if score #zs room matches 1 run fill -45 201 24 -45 201 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -43 201 24 -43 201 24 minecraft:red_sand
execute if score #zs room matches 1 run fill -41 201 24 -41 201 32 minecraft:red_sand
execute if score #zs room matches 1 run fill -46 201 25 -46 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -56 201 27 -56 201 28 minecraft:red_sand
execute if score #zs room matches 1 run fill -58 201 28 -57 201 28 minecraft:red_sand
execute if score #zs room matches 1 run fill -55 201 28 -55 201 34 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 29 -58 201 29 minecraft:red_sand
execute if score #zs room matches 1 run fill -44 201 29 -44 201 31 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 30 -59 201 33 minecraft:red_sand
execute if score #zs room matches 1 run fill -43 201 30 -43 201 32 minecraft:red_sand
execute if score #zs room matches 1 run fill -42 201 31 -42 201 32 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 31 -29 201 31 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 32 -39 201 32 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 32 -34 201 33 minecraft:red_sand
execute if score #zs room matches 1 run fill -29 201 32 -29 201 33 minecraft:red_sand
execute if score #zs room matches 1 run fill -58 201 33 -58 201 34 minecraft:red_sand
execute if score #zs room matches 1 run fill -38 201 33 -38 201 33 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 33 -30 201 33 minecraft:red_sand
execute if score #zs room matches 1 run fill -28 201 33 -28 201 33 minecraft:red_sand
execute if score #zs room matches 1 run fill -57 201 34 -56 201 34 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 34 -37 201 36 minecraft:red_sand
execute if score #zs room matches 1 run fill -56 201 35 -56 201 35 minecraft:red_sand
execute if score #zs room matches 1 run fill -55 201 21 -52 201 21 minecraft:sandstone
execute if score #zs room matches 1 run fill -55 202 21 -52 202 21 minecraft:red_sand
execute if score #zs room matches 1 run fill -54 201 22 -50 201 22 minecraft:sandstone
execute if score #zs room matches 1 run fill -54 202 22 -50 202 22 minecraft:red_sand
execute if score #zs room matches 1 run fill -42 201 24 -42 201 30 minecraft:sandstone
execute if score #zs room matches 1 run fill -42 202 24 -42 202 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -43 201 25 -43 201 29 minecraft:sandstone
execute if score #zs room matches 1 run fill -43 202 25 -43 202 29 minecraft:red_sand
execute if score #zs room matches 1 run fill -44 201 26 -44 201 28 minecraft:sandstone
execute if score #zs room matches 1 run fill -44 202 26 -44 202 28 minecraft:red_sand
execute if score #zs room matches 1 run fill -57 201 29 -56 201 33 minecraft:sandstone
execute if score #zs room matches 1 run fill -57 202 29 -56 202 33 minecraft:red_sand
execute if score #zs room matches 1 run fill -58 201 30 -58 201 32 minecraft:sandstone
execute if score #zs room matches 1 run fill -58 202 30 -58 202 32 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 32 -30 201 32 minecraft:sandstone
execute if score #zs room matches 1 run fill -33 202 32 -30 202 32 minecraft:red_sand
execute if score #zs room matches 1 run fill -49 201 22 -49 207 24 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -49 208 22 -49 208 24 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 23 -50 207 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -50 208 23 -50 208 23 minecraft:red_sand
execute if score #zs room matches 1 run fill -48 201 23 -48 207 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -48 208 23 -48 208 23 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 186 14 -43 199 19 minecraft:sandstone
execute if score #zs room matches 1 run fill -33 186 20 -28 199 29 minecraft:sandstone
execute if score #zs room matches 1 run fill -49 186 15 -44 186 18 minecraft:sandstone
execute if score #zs room matches 1 run fill -49 187 15 -44 188 18 minecraft:sand
execute if score #zs room matches 1 run fill -49 189 15 -44 201 18 minecraft:air
execute if score #zs room matches 1 run fill -32 186 21 -29 186 28 minecraft:sandstone
execute if score #zs room matches 1 run fill -32 187 21 -29 188 28 minecraft:sand
execute if score #zs room matches 2 run fill -32 189 21 -29 201 28 minecraft:air
execute if score #zs room matches 3 positioned -39 201 38 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 4 positioned -59 201 17 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned -57 201 24 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned -36 201 21 run function rlk:room/prop/sd_pots
execute if score #zs room matches 7 positioned -43 202 22 run function rlk:room/prop/sd_rock
execute if score #zs room matches 7 positioned -53 201 25 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned -37 201 25 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned -28 201 24 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned -40 201 30 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 7 positioned -49 201 25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -30 201 25 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -51 201 34 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -43 201 37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -45 201 2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -56 201 11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -59 201 37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -26 201 26 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -45 201 4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -57 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -52 201 5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -55 201 16 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -45 201 21 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -54 202 23 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -54 201 30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -44 201 12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -26 201 34 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -44 201 8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -56 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -39 201 36 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -59 201 5 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -26 201 22 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 run setblock -49 209 23 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -49 209 24 minecraft:dead_bush keep
return 8
