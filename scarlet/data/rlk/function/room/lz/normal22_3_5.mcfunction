# 구역 건설 (normal22_3, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 19 -41 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 18 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 201 0 -22 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 1 run fill -40 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 20 -40 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -21 201 20 -21 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 39 -22 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 1 run fill -39 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -28 200 30 -25 200 32 minecraft:sandstone
execute if score #zs room matches 1 run fill -33 200 32 -32 200 35 minecraft:sandstone
execute if score #zs room matches 1 run fill -28 200 2 -27 200 3 minecraft:sandstone
execute if score #zs room matches 1 run fill -54 200 10 -53 200 12 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 202 14 -60 202 19 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 209 12 -60 210 17 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -60 206 4 -60 208 5 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -60 204 0 -60 205 1 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -60 208 11 -60 209 14 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -58 208 0 -53 209 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -58 210 0 -58 210 0 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -46 201 0 -45 202 0 minecraft:sandstone
execute if score #zs room matches 1 run fill -58 210 0 -55 210 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -59 207 0 -54 208 0 minecraft:sandstone
execute if score #zs room matches 1 run fill -46 202 0 -42 202 0 minecraft:terracotta
execute if score #zs room matches 1 run fill -59 203 19 -59 206 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -49 201 19 -46 203 19 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -55 203 19 -55 206 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -44 204 19 -44 205 19 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 204 17 -21 206 18 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -21 209 15 -21 209 18 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -21 209 17 -21 210 19 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -21 206 9 -21 208 12 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -21 202 16 -21 204 18 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -21 205 2 -21 206 7 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -37 201 0 -34 201 0 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -31 209 0 -29 210 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -31 210 0 -27 210 0 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -26 204 0 -26 204 0 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -36 203 0 -33 204 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -29 206 0 -29 209 0 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -40 201 22 -40 201 25 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -40 208 20 -40 210 24 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 204 30 -40 206 31 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -21 208 24 -21 210 24 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 210 23 -21 210 28 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 202 31 -21 204 32 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -21 201 26 -21 204 29 minecraft:terracotta
execute if score #zs room matches 1 run fill -24 203 39 -23 204 39 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -27 205 39 -23 205 39 minecraft:terracotta
execute if score #zs room matches 1 run fill -25 202 39 -21 205 39 minecraft:sandstone
execute if score #zs room matches 1 run fill -34 201 39 -32 203 39 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 1 -41 210 18 minecraft:air
execute if score #zs room matches 1 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -40 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 1 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 1 run fill -24 201 1 -24 201 5 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 3 -50 201 18 minecraft:red_sand
execute if score #zs room matches 1 run fill -25 201 6 -25 201 17 minecraft:red_sand
execute if score #zs room matches 1 run fill -49 201 8 -45 201 8 minecraft:red_sand
execute if score #zs room matches 1 run fill -49 201 9 -48 201 18 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 15 -26 201 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -23 201 15 -22 201 16 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 16 -33 201 16 minecraft:red_sand
execute if score #zs room matches 1 run fill -29 201 16 -26 201 16 minecraft:red_sand
execute if score #zs room matches 1 run fill -24 201 16 -24 201 17 minecraft:red_sand
execute if score #zs room matches 1 run fill -47 201 17 -43 201 18 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 17 -35 201 17 minecraft:red_sand
execute if score #zs room matches 1 run fill -27 201 17 -26 201 17 minecraft:red_sand
execute if score #zs room matches 1 run fill -23 201 17 -23 201 17 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 18 -36 201 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -26 201 18 -26 201 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 19 -37 201 23 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 19 -27 201 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -25 201 19 -25 201 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -31 201 20 -31 201 27 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 23 -36 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 25 -35 201 26 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 26 -33 201 26 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 27 -32 201 27 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 27 -29 201 27 minecraft:red_sand
execute if score #zs room matches 1 run fill -23 201 1 -22 201 14 minecraft:sandstone
execute if score #zs room matches 1 run fill -23 202 1 -22 202 14 minecraft:red_sand
execute if score #zs room matches 1 run fill -24 201 6 -24 201 15 minecraft:sandstone
execute if score #zs room matches 1 run fill -24 202 6 -24 202 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 16 -30 201 17 minecraft:sandstone
execute if score #zs room matches 1 run fill -32 202 16 -30 202 17 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 17 -33 201 18 minecraft:sandstone
execute if score #zs room matches 1 run fill -34 202 17 -33 202 18 minecraft:red_sand
execute if score #zs room matches 1 run fill -29 201 17 -28 201 18 minecraft:sandstone
execute if score #zs room matches 1 run fill -29 202 17 -28 202 18 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 18 -35 201 24 minecraft:sandstone
execute if score #zs room matches 1 run fill -35 202 18 -35 202 24 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 18 -30 201 18 minecraft:sandstone
execute if score #zs room matches 1 run fill -30 202 18 -30 202 18 minecraft:red_sand
execute if score #zs room matches 1 run fill -27 201 18 -27 201 18 minecraft:sandstone
execute if score #zs room matches 1 run fill -27 202 18 -27 202 18 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 19 -34 201 19 minecraft:sandstone
execute if score #zs room matches 1 run fill -34 202 19 -34 202 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -31 201 19 -31 201 19 minecraft:sandstone
execute if score #zs room matches 1 run fill -31 202 19 -31 202 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 20 -36 201 22 minecraft:sandstone
execute if score #zs room matches 1 run fill -36 202 20 -36 202 22 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 20 -32 201 26 minecraft:sandstone
execute if score #zs room matches 1 run fill -32 202 20 -32 202 26 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 23 -34 201 25 minecraft:sandstone
execute if score #zs room matches 1 run fill -34 202 23 -34 202 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 24 -33 201 25 minecraft:sandstone
execute if score #zs room matches 1 run fill -33 202 24 -33 202 25 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 18 -31 202 18 minecraft:sandstone
execute if score #zs room matches 1 run fill -32 203 18 -31 203 18 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 19 -32 202 19 minecraft:sandstone
execute if score #zs room matches 1 run fill -33 203 19 -32 203 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 20 -33 202 22 minecraft:sandstone
execute if score #zs room matches 1 run fill -34 203 20 -33 203 22 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 23 -33 202 23 minecraft:sandstone
execute if score #zs room matches 1 run fill -33 203 23 -33 203 23 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 28 -38 206 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -39 207 28 -38 207 29 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 26 -38 206 27 minecraft:terracotta
execute if score #zs room matches 1 run fill -39 207 26 -38 207 27 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 10 -36 207 11 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -37 208 10 -36 208 11 minecraft:red_sand
execute if score #zs room matches 1 run fill -58 186 0 -52 199 10 minecraft:sandstone
execute if score #zs room matches 1 run fill -48 186 0 -40 199 6 minecraft:sandstone
execute if score #zs room matches 1 run fill -58 186 12 -52 199 19 minecraft:sandstone
execute if score #zs room matches 1 run fill -30 186 29 -21 199 33 minecraft:sandstone
execute if score #zs room matches 1 run fill -57 186 1 -53 186 9 minecraft:sandstone
execute if score #zs room matches 1 run fill -57 187 1 -53 188 9 minecraft:sand
execute if score #zs room matches 1 run fill -57 189 1 -53 201 9 minecraft:air
execute if score #zs room matches 1 run fill -47 186 1 -41 186 5 minecraft:sandstone
execute if score #zs room matches 1 run fill -47 187 1 -41 188 5 minecraft:sand
execute if score #zs room matches 1 run fill -47 189 1 -41 201 5 minecraft:air
execute if score #zs room matches 1 run fill -57 186 13 -53 186 18 minecraft:sandstone
execute if score #zs room matches 1 run fill -57 187 13 -53 188 18 minecraft:sand
execute if score #zs room matches 1 run fill -57 189 13 -53 201 18 minecraft:air
execute if score #zs room matches 1 run fill -29 186 30 -22 186 32 minecraft:sandstone
execute if score #zs room matches 1 run fill -29 187 30 -22 188 32 minecraft:sand
execute if score #zs room matches 2 run fill -29 189 30 -22 201 32 minecraft:air
execute if score #zs room matches 3 positioned -27 201 33 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 4 positioned -46 201 15 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned -35 201 32 run function rlk:room/prop/sd_palm
execute if score #zs room matches 6 positioned -23 203 10 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned -27 201 28 run function rlk:room/prop/sd_rock
execute if score #zs room matches 8 positioned -27 201 21 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 9 positioned -34 201 35 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned -28 202 15 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 9 positioned -40 201 17 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned -36 203 20 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned -39 201 6 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 9 positioned -23 203 4 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned -31 202 20 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -39 201 30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -42 201 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -36 201 27 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -31 201 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -40 201 13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -24 202 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -54 201 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -32 201 31 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -31 202 20 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -23 203 13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -44 202 17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -35 201 35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -56 201 15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -25 201 31 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -42 201 15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -35 202 17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -31 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -23 203 11 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 run setblock -39 208 28 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock -38 208 26 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock -36 209 11 minecraft:dead_bush keep
return 10
