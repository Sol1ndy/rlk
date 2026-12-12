# 구역 건설 (levelup10_3, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -60 39 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -59 39 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -59 39 209 -41 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -21 39 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -40 39 208 -22 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -40 39 209 -22 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 40 200 -60 59 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill 59 201 -60 59 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 -60 58 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 -59 58 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 40 209 -59 58 209 -41 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 40 200 -40 59 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 59 201 -40 59 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 -21 58 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 -40 58 208 -22 minecraft:air
execute if score #zs room matches 1 run fill 40 209 -40 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 34 200 -53 37 200 -51 minecraft:sand
execute if score #zs room matches 1 run fill 25 200 -45 29 200 -43 minecraft:sand
execute if score #zs room matches 1 run fill 43 200 -58 45 200 -56 minecraft:sandstone
execute if score #zs room matches 1 run fill 25 200 -37 26 200 -35 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 46 200 -47 47 200 -44 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 23 200 -48 25 200 -45 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 37 200 -51 39 200 -49 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 20 203 -50 20 205 -46 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 20 206 -48 20 207 -45 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 20 209 -59 20 210 -56 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 36 205 -60 36 208 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 26 207 -60 26 209 -60 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 27 210 -60 31 210 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 20 208 -60 24 210 -60 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 202 -36 20 203 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 207 -39 20 208 -39 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 20 201 -31 20 203 -29 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 206 -37 20 208 -35 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 20 209 -40 20 209 -39 minecraft:sandstone
execute if score #zs room matches 1 run fill 24 208 -21 26 210 -21 minecraft:terracotta
execute if score #zs room matches 1 run fill 20 203 -21 20 205 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 22 210 -21 24 210 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 59 209 -42 59 210 -41 minecraft:terracotta
execute if score #zs room matches 1 run fill 59 201 -48 59 201 -48 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 59 206 -43 59 208 -43 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 59 203 -58 59 205 -53 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 59 209 -53 59 210 -49 minecraft:sandstone
execute if score #zs room matches 1 run fill 59 202 -54 59 202 -53 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 50 210 -60 55 210 -60 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 55 201 -60 56 201 -60 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 55 206 -60 57 209 -60 minecraft:sandstone
execute if score #zs room matches 1 run fill 59 202 -35 59 202 -33 minecraft:sandstone
execute if score #zs room matches 1 run fill 59 206 -33 59 207 -32 minecraft:sandstone
execute if score #zs room matches 1 run fill 59 202 -23 59 202 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill 59 201 -39 59 203 -36 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 59 201 -25 59 204 -25 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 43 204 -21 47 204 -21 minecraft:terracotta
execute if score #zs room matches 1 run fill 40 207 -21 45 207 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 52 201 -21 57 201 -21 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 44 205 -21 48 207 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 -60 39 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 -59 39 210 -41 minecraft:air
execute if score #zs room matches 1 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 -21 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 -40 39 210 -22 minecraft:air
execute if score #zs room matches 1 run fill 59 210 -60 59 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 -60 58 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 -59 58 210 -41 minecraft:air
execute if score #zs room matches 1 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 -40 58 210 -22 minecraft:air
execute if score #zs room matches 1 run fill 21 201 -59 29 201 -57 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 -56 29 201 -54 minecraft:red_sand
execute if score #zs room matches 1 run fill 53 201 -46 55 201 -46 minecraft:red_sand
execute if score #zs room matches 1 run fill 52 201 -45 54 201 -45 minecraft:red_sand
execute if score #zs room matches 1 run fill 51 201 -44 52 201 -43 minecraft:red_sand
execute if score #zs room matches 1 run fill 50 201 -43 50 201 -40 minecraft:red_sand
execute if score #zs room matches 1 run fill 58 201 -43 58 201 -43 minecraft:red_sand
execute if score #zs room matches 1 run fill 49 201 -42 49 201 -38 minecraft:red_sand
execute if score #zs room matches 1 run fill 51 201 -42 51 201 -42 minecraft:red_sand
execute if score #zs room matches 1 run fill 48 201 -41 48 201 -38 minecraft:red_sand
execute if score #zs room matches 1 run fill 58 201 -41 58 201 -40 minecraft:red_sand
execute if score #zs room matches 1 run fill 45 201 -37 45 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill 58 201 -36 58 201 -33 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 -35 41 201 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 -34 34 201 -28 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 -34 42 201 -28 minecraft:red_sand
execute if score #zs room matches 1 run fill 56 201 -34 57 201 -32 minecraft:red_sand
execute if score #zs room matches 1 run fill 53 201 -33 55 201 -32 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 -31 33 201 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill 43 201 -31 43 201 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 -27 31 201 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 -26 32 201 -24 minecraft:red_sand
execute if score #zs room matches 1 run fill 25 201 -25 27 201 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill 31 201 -25 31 201 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 -25 33 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 -24 26 201 -24 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 -24 34 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 -23 25 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill 55 201 -45 55 201 -34 minecraft:sandstone
execute if score #zs room matches 1 run fill 55 202 -45 55 202 -34 minecraft:red_sand
execute if score #zs room matches 1 run fill 53 201 -44 54 201 -34 minecraft:sandstone
execute if score #zs room matches 1 run fill 53 202 -44 54 202 -34 minecraft:red_sand
execute if score #zs room matches 1 run fill 56 201 -43 57 201 -35 minecraft:sandstone
execute if score #zs room matches 1 run fill 56 202 -43 57 202 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill 52 201 -42 52 201 -38 minecraft:sandstone
execute if score #zs room matches 1 run fill 52 202 -42 52 202 -38 minecraft:red_sand
execute if score #zs room matches 1 run fill 58 201 -42 58 201 -42 minecraft:sandstone
execute if score #zs room matches 1 run fill 58 202 -42 58 202 -42 minecraft:red_sand
execute if score #zs room matches 1 run fill 51 201 -41 51 201 -38 minecraft:sandstone
execute if score #zs room matches 1 run fill 51 202 -41 51 202 -38 minecraft:red_sand
execute if score #zs room matches 1 run fill 50 201 -39 50 201 -38 minecraft:sandstone
execute if score #zs room matches 1 run fill 50 202 -39 50 202 -38 minecraft:red_sand
execute if score #zs room matches 1 run fill 58 201 -39 58 201 -37 minecraft:sandstone
execute if score #zs room matches 1 run fill 58 202 -39 58 202 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill 46 201 -36 46 201 -36 minecraft:sandstone
execute if score #zs room matches 1 run fill 46 202 -36 46 202 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill 37 201 -26 37 201 -26 minecraft:sandstone
execute if score #zs room matches 1 run fill 37 202 -26 37 202 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill 28 201 -25 30 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill 28 202 -25 30 202 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 -24 27 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill 27 202 -24 27 202 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill 31 201 -24 31 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill 31 202 -24 31 202 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 -23 26 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill 26 202 -23 26 202 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 -23 32 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill 32 202 -23 32 202 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill 36 201 -26 36 201 -26 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 36 202 -26 36 202 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill 38 201 -26 38 201 -26 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 38 202 -26 38 202 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill 46 201 -37 46 201 -37 minecraft:terracotta
execute if score #zs room matches 1 run fill 46 202 -37 46 202 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill 46 201 -35 46 201 -35 minecraft:terracotta
execute if score #zs room matches 1 run fill 46 202 -35 46 202 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill 48 201 -37 52 202 -37 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 48 203 -37 52 203 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill 48 201 -36 50 202 -35 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 48 203 -36 50 203 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill 47 201 -34 47 202 -33 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 47 203 -34 47 203 -33 minecraft:red_sand
execute if score #zs room matches 1 run fill 48 201 -32 52 202 -32 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 48 203 -32 52 203 -32 minecraft:red_sand
execute if score #zs room matches 1 run fill 36 201 -25 39 202 -23 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 36 203 -25 39 203 -23 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 -22 38 202 -22 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 35 203 -22 38 203 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill 47 201 -37 47 202 -35 minecraft:terracotta
execute if score #zs room matches 1 run fill 47 203 -37 47 203 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill 51 201 -36 52 202 -33 minecraft:terracotta
execute if score #zs room matches 1 run fill 51 203 -36 52 203 -33 minecraft:red_sand
execute if score #zs room matches 1 run fill 48 201 -34 50 202 -33 minecraft:terracotta
execute if score #zs room matches 1 run fill 48 203 -34 50 203 -33 minecraft:red_sand
execute if score #zs room matches 1 run fill 47 201 -32 47 202 -32 minecraft:terracotta
execute if score #zs room matches 1 run fill 47 203 -32 47 203 -32 minecraft:red_sand
execute if score #zs room matches 1 run fill 35 201 -25 35 202 -23 minecraft:terracotta
execute if score #zs room matches 1 run fill 35 203 -25 35 203 -23 minecraft:red_sand
execute if score #zs room matches 1 run fill 39 201 -22 39 202 -22 minecraft:terracotta
execute if score #zs room matches 1 run fill 39 203 -22 39 203 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 -38 34 206 -37 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 33 207 -38 34 207 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill 32 201 -37 32 206 -36 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 32 207 -37 32 207 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 -36 33 206 -36 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 33 207 -36 33 207 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 -32 31 206 -31 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 30 207 -32 31 207 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill 55 201 -30 56 206 -29 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 55 207 -30 56 207 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill 54 201 -29 54 206 -29 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 54 207 -29 54 207 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill 54 201 -28 55 206 -28 minecraft:terracotta
execute if score #zs room matches 1 run fill 54 207 -28 55 207 -28 minecraft:red_sand
execute if score #zs room matches 1 run fill 56 201 -48 58 207 -47 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 56 208 -48 58 208 -47 minecraft:red_sand
execute if score #zs room matches 1 run fill 56 201 -46 56 207 -45 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 56 208 -46 56 208 -45 minecraft:red_sand
execute if score #zs room matches 1 run fill 57 201 -46 58 207 -44 minecraft:terracotta
execute if score #zs room matches 1 run fill 57 208 -46 58 208 -44 minecraft:red_sand
execute if score #zs room matches 1 run fill 56 201 -44 56 207 -44 minecraft:terracotta
execute if score #zs room matches 1 run fill 56 208 -44 56 208 -44 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 -40 22 207 -38 minecraft:terracotta
execute if score #zs room matches 1 run fill 21 208 -40 22 208 -38 minecraft:red_sand
execute if score #zs room matches 1 run fill 31 186 -60 40 199 -53 minecraft:sandstone
execute if score #zs room matches 1 run fill 26 186 -52 33 199 -44 minecraft:sandstone
execute if score #zs room matches 1 run fill 32 186 -59 39 186 -54 minecraft:sandstone
execute if score #zs room matches 1 run fill 32 187 -59 39 188 -54 minecraft:sand
execute if score #zs room matches 1 run fill 32 189 -59 39 201 -54 minecraft:air
execute if score #zs room matches 1 run fill 27 186 -51 32 186 -45 minecraft:sandstone
execute if score #zs room matches 1 run fill 27 187 -51 32 188 -45 minecraft:sand
execute if score #zs room matches 2 run fill 27 189 -51 32 201 -45 minecraft:air
execute if score #zs room matches 3 positioned 42 201 -47 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 4 positioned 28 202 -55 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned 21 201 -28 run function rlk:room/prop/sd_pots
execute if score #zs room matches 6 positioned 40 201 -50 run function rlk:room/prop/sd_palm
execute if score #zs room matches 7 positioned 48 201 -42 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned 25 201 -34 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned 35 201 -42 run function rlk:room/prop/sd_palm
execute if score #zs room matches 9 positioned 53 203 -42 run function rlk:room/prop/sd_rock
execute if score #zs room matches 9 positioned 58 201 -57 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 9 positioned 27 201 -52 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned 33 201 -50 run function rlk:room/prop/sd_rock
execute if score #zs room matches 9 positioned 41 202 -30 run function rlk:room/prop/sd_pots
execute if score #zs room matches 9 positioned 28 201 -28 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned 21 201 -33 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned 31 203 -24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 50 201 -46 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 27 201 -44 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 30 201 -29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 58 202 -40 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 44 201 -33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 44 201 -57 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 28 201 -44 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 26 202 -55 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 45 202 -36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 36 201 -41 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 39 202 -30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 46 201 -54 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 37 201 -47 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 24 202 -59 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 45 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 44 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 39 201 -54 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 57 203 -35 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned 58 203 -37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 51 201 -46 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 47 201 -56 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 38 201 -54 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 41 201 -26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned 45 201 -48 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 run setblock 21 209 -39 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 30 208 -32 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 31 208 -31 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 32 208 -36 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 33 208 -38 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 34 208 -38 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 55 208 -29 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 56 208 -30 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 57 209 -48 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 57 209 -46 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 57 209 -45 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 58 209 -48 minecraft:dead_bush keep
execute if score #zs room matches 9 run setblock 58 209 -47 minecraft:dead_bush keep
return 10
