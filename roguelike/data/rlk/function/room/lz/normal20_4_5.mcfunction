# 구역 건설 (normal20_4, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 40 -41 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 40 -60 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 40 -41 209 40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 59 -41 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 41 -41 208 58 minecraft:air
execute if score #zs room matches 1 run fill -59 209 41 -41 209 58 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 20 -40 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -21 201 20 -21 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 20 -22 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 21 -22 208 39 minecraft:air
execute if score #zs room matches 1 run fill -39 209 21 -22 209 39 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 40 -21 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 59 -21 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 201 40 -21 208 58 minecraft:air
execute if score #zs room matches 1 run fill -40 209 40 -21 209 58 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -20 200 40 -1 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill -1 201 40 -1 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 201 40 -2 209 40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 201 59 -2 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 201 41 -2 208 58 minecraft:air
execute if score #zs room matches 1 run fill -20 209 41 -2 209 58 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -56 200 53 -53 200 56 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -12 200 51 -9 200 54 minecraft:sand
execute if score #zs room matches 1 run fill -40 200 54 -38 200 57 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -58 200 46 -55 200 49 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -34 200 25 -32 200 28 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 200 22 -35 200 24 minecraft:sand
execute if score #zs room matches 1 run fill -45 200 53 -43 200 54 minecraft:sand
execute if score #zs room matches 1 run fill -52 200 46 -51 200 48 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -53 200 43 -52 200 45 minecraft:sand
execute if score #zs room matches 1 run fill -42 200 42 -41 200 45 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -46 200 52 -44 200 54 minecraft:sandstone
execute if score #zs room matches 1 run fill -35 200 40 -32 200 42 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 207 48 -60 210 53 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 209 54 -60 210 57 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -60 210 40 -60 210 45 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 201 45 -60 204 47 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -60 201 54 -60 202 57 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -54 208 40 -50 208 40 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -53 209 40 -48 210 40 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -47 204 40 -45 207 40 minecraft:sandstone
execute if score #zs room matches 1 run fill -52 207 40 -51 208 40 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -47 204 40 -42 205 40 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -60 209 40 -56 210 40 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -52 204 59 -49 204 59 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -49 202 59 -45 204 59 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 205 33 -40 207 33 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -40 209 36 -40 210 36 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -40 209 23 -40 210 26 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -21 207 27 -21 210 28 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -21 210 25 -21 210 27 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 207 23 -21 208 23 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -22 209 20 -21 209 20 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -32 204 20 -28 205 20 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -27 206 20 -24 209 20 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -39 206 20 -39 207 20 minecraft:terracotta
execute if score #zs room matches 1 run fill -31 208 59 -28 209 59 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -36 208 59 -35 210 59 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -39 203 59 -37 204 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -37 201 59 -36 202 59 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -40 206 59 -35 209 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -1 201 40 -1 203 43 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -1 207 50 -1 210 52 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -1 201 40 -1 204 40 minecraft:terracotta
execute if score #zs room matches 1 run fill -6 204 40 -5 207 40 minecraft:sandstone
execute if score #zs room matches 1 run fill -14 206 40 -14 207 40 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -13 206 40 -12 209 40 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -9 202 59 -8 202 59 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -6 206 59 -4 207 59 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -12 203 59 -10 206 59 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -20 202 59 -15 204 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -60 210 40 -60 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 40 -41 210 40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 59 -41 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 41 -41 210 58 minecraft:air
execute if score #zs room matches 1 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 21 -22 210 39 minecraft:air
execute if score #zs room matches 1 run fill -40 210 59 -21 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -40 210 40 -21 210 58 minecraft:air
execute if score #zs room matches 1 run fill -1 210 40 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -20 210 40 -2 210 40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -20 210 59 -2 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -20 210 41 -2 210 58 minecraft:air
execute if score #zs room matches 1 run fill -24 201 24 -24 201 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -23 201 25 -23 201 29 minecraft:red_sand
execute if score #zs room matches 1 run fill -31 201 26 -25 201 29 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 30 -25 201 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -29 201 31 -25 201 32 minecraft:red_sand
execute if score #zs room matches 1 run fill -28 201 33 -23 201 35 minecraft:red_sand
execute if score #zs room matches 1 run fill -28 201 36 -25 201 36 minecraft:red_sand
execute if score #zs room matches 1 run fill -28 201 37 -26 201 37 minecraft:red_sand
execute if score #zs room matches 1 run fill -28 201 38 -27 201 42 minecraft:red_sand
execute if score #zs room matches 1 run fill -31 201 40 -29 201 41 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 41 -20 201 53 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 41 -11 201 47 minecraft:red_sand
execute if score #zs room matches 1 run fill -7 201 41 -6 201 41 minecraft:red_sand
execute if score #zs room matches 1 run fill -29 201 42 -29 201 42 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 201 42 -8 201 43 minecraft:red_sand
execute if score #zs room matches 1 run fill -27 201 43 -26 201 45 minecraft:red_sand
execute if score #zs room matches 1 run fill -25 201 44 -25 201 52 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 44 -9 201 47 minecraft:red_sand
execute if score #zs room matches 1 run fill -28 201 45 -28 201 45 minecraft:red_sand
execute if score #zs room matches 1 run fill -24 201 45 -21 201 53 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 46 -10 201 47 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 48 -16 201 49 minecraft:red_sand
execute if score #zs room matches 1 run fill -57 201 50 -48 201 50 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 50 -17 201 51 minecraft:red_sand
execute if score #zs room matches 1 run fill -52 201 51 -52 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill -48 201 51 -48 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 52 -18 201 52 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 58 -49 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill -24 201 36 -23 201 37 minecraft:sandstone
execute if score #zs room matches 1 run fill -24 202 36 -23 202 37 minecraft:red_sand
execute if score #zs room matches 1 run fill -25 201 37 -25 201 43 minecraft:sandstone
execute if score #zs room matches 1 run fill -25 202 37 -25 202 43 minecraft:red_sand
execute if score #zs room matches 1 run fill -26 201 38 -26 201 42 minecraft:sandstone
execute if score #zs room matches 1 run fill -26 202 38 -26 202 42 minecraft:red_sand
execute if score #zs room matches 1 run fill -21 201 41 -21 201 44 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 202 41 -21 202 44 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 41 -8 201 41 minecraft:sandstone
execute if score #zs room matches 1 run fill -10 202 41 -8 202 41 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 42 -9 201 43 minecraft:sandstone
execute if score #zs room matches 1 run fill -10 202 42 -9 202 43 minecraft:red_sand
execute if score #zs room matches 1 run fill -24 201 43 -22 201 44 minecraft:sandstone
execute if score #zs room matches 1 run fill -24 202 43 -22 202 44 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 44 -10 201 45 minecraft:sandstone
execute if score #zs room matches 1 run fill -10 202 44 -10 202 45 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 51 -49 201 57 minecraft:sandstone
execute if score #zs room matches 1 run fill -51 202 51 -49 202 57 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 58 -51 201 58 minecraft:sandstone
execute if score #zs room matches 1 run fill -51 202 58 -51 202 58 minecraft:red_sand
execute if score #zs room matches 1 run fill -24 201 38 -23 202 42 minecraft:sandstone
execute if score #zs room matches 1 run fill -24 203 38 -23 203 42 minecraft:red_sand
execute if score #zs room matches 1 run fill -22 201 40 -21 202 40 minecraft:sandstone
execute if score #zs room matches 1 run fill -22 203 40 -21 203 40 minecraft:red_sand
execute if score #zs room matches 1 run fill -22 201 41 -22 202 42 minecraft:sandstone
execute if score #zs room matches 1 run fill -22 203 41 -22 203 42 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 30 -34 207 30 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -36 208 30 -34 208 30 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 31 -35 207 31 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -36 208 31 -35 208 31 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 57 -17 207 58 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -18 208 57 -17 208 58 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 58 -19 207 58 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -20 208 58 -19 208 58 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 29 -34 207 29 minecraft:terracotta
execute if score #zs room matches 1 run fill -35 208 29 -34 208 29 minecraft:red_sand
execute if score #zs room matches 1 run fill -22 201 34 -22 207 39 minecraft:terracotta
execute if score #zs room matches 1 run fill -22 208 34 -22 208 39 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 57 -19 207 57 minecraft:terracotta
execute if score #zs room matches 1 run fill -20 208 57 -19 208 57 minecraft:red_sand
execute if score #zs room matches 1 run fill -46 186 40 -42 199 51 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 186 42 -52 199 48 minecraft:sandstone
execute if score #zs room matches 1 run fill -50 186 42 -45 199 48 minecraft:sandstone
execute if score #zs room matches 1 run fill -43 186 42 -40 199 48 minecraft:sandstone
execute if score #zs room matches 1 run fill -46 186 53 -42 199 59 minecraft:sandstone
execute if score #zs room matches 1 run fill -45 186 41 -43 186 50 minecraft:sandstone
execute if score #zs room matches 1 run fill -45 187 41 -43 188 50 minecraft:sand
execute if score #zs room matches 1 run fill -45 189 41 -43 201 50 minecraft:air
execute if score #zs room matches 1 run fill -59 186 43 -53 186 47 minecraft:sandstone
execute if score #zs room matches 1 run fill -59 187 43 -53 188 47 minecraft:sand
execute if score #zs room matches 1 run fill -59 189 43 -53 201 47 minecraft:air
execute if score #zs room matches 1 run fill -49 186 43 -46 186 47 minecraft:sandstone
execute if score #zs room matches 1 run fill -49 187 43 -46 188 47 minecraft:sand
execute if score #zs room matches 1 run fill -49 189 43 -46 201 47 minecraft:air
execute if score #zs room matches 1 run fill -42 186 43 -41 186 47 minecraft:sandstone
execute if score #zs room matches 1 run fill -42 187 43 -41 188 47 minecraft:sand
execute if score #zs room matches 1 run fill -42 189 43 -41 201 47 minecraft:air
execute if score #zs room matches 1 run fill -45 186 54 -43 186 58 minecraft:sandstone
execute if score #zs room matches 1 run fill -45 187 54 -43 188 58 minecraft:sand
execute if score #zs room matches 2 run fill -45 189 54 -43 201 58 minecraft:air
execute if score #zs room matches 3 positioned -35 201 38 run function rlk:room/prop/sd_palm
execute if score #zs room matches 4 positioned -32 201 31 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned -37 201 55 run function rlk:room/prop/sd_palm
execute if score #zs room matches 6 positioned -11 201 48 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned -39 201 29 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 8 positioned -13 201 52 run function rlk:room/prop/sd_pots
execute if score #zs room matches 9 positioned -20 202 41 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 10 positioned -26 202 44 run function rlk:room/prop/sd_rock
execute if score #zs room matches 10 positioned -37 201 58 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 10 positioned -18 201 46 run function rlk:room/prop/sd_rock
execute if score #zs room matches 10 positioned -7 201 53 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 10 positioned -38 201 49 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 10 positioned -56 201 48 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 10 positioned -50 201 45 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 10 positioned -44 201 53 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 10 positioned -5 201 43 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 10 positioned -29 201 36 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 10 positioned -35 201 46 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 10 positioned -38 201 50 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -56 201 42 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -53 201 49 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -55 201 44 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -45 201 55 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -45 201 51 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -26 202 45 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -53 201 44 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -26 202 32 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -14 201 57 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -45 201 51 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -41 201 49 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -57 201 58 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -40 201 40 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -49 203 53 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -33 201 25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -9 202 44 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -29 201 39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -13 201 48 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -48 201 42 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -12 201 49 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -25 201 24 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -34 201 41 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -34 201 55 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -9 202 45 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -19 202 52 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -18 201 44 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -11 201 52 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -32 201 32 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -16 201 56 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 run setblock -35 209 29 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -35 209 30 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -34 209 29 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -22 209 34 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -22 209 35 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -22 209 36 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -22 209 37 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -22 209 38 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -20 209 57 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -17 209 58 minecraft:dead_bush keep
return 11
