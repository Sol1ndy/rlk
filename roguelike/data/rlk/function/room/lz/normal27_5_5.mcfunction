# 구역 건설 (normal27_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -40 59 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 40 201 -40 40 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 59 201 -40 59 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 -40 58 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 41 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 40 201 -20 40 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 -1 58 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 -20 58 208 -2 minecraft:air
execute if score #zs room matches 1 run fill 41 209 -20 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 48 200 -14 52 200 -12 minecraft:sand
execute if score #zs room matches 1 run fill 43 200 -27 45 200 -26 minecraft:sand
execute if score #zs room matches 1 run fill 44 200 -4 46 200 -3 minecraft:sand
execute if score #zs room matches 1 run fill 42 200 -8 44 200 -6 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 44 200 -8 48 200 -5 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 57 200 -38 58 200 -36 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 205 -27 40 208 -24 minecraft:sandstone
execute if score #zs room matches 1 run fill 40 201 -36 40 203 -34 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 40 203 -28 40 206 -28 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 59 209 -29 59 210 -24 minecraft:sandstone
execute if score #zs room matches 1 run fill 59 208 -26 59 208 -25 minecraft:terracotta
execute if score #zs room matches 1 run fill 59 201 -24 59 203 -24 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 59 207 -27 59 210 -25 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 55 201 -40 57 201 -40 minecraft:terracotta
execute if score #zs room matches 1 run fill 49 203 -40 52 203 -40 minecraft:terracotta
execute if score #zs room matches 1 run fill 58 206 -40 59 206 -40 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 40 203 -4 40 204 -2 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 40 206 -16 40 209 -12 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 40 201 -12 40 204 -11 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 40 204 -13 40 204 -9 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 59 201 -12 59 202 -11 minecraft:sandstone
execute if score #zs room matches 1 run fill 59 207 -3 59 210 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill 59 208 -11 59 210 -6 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 59 204 -19 59 207 -14 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 59 208 -7 59 210 -7 minecraft:terracotta
execute if score #zs room matches 1 run fill 42 202 -1 47 204 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 44 206 -1 45 209 -1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 41 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 1 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 41 210 -20 58 210 -2 minecraft:air
execute if score #zs room matches 1 run fill 45 201 -39 46 201 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 -37 44 201 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill 46 201 -36 46 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill 46 201 -31 49 201 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill 46 201 -30 46 201 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill 49 201 -30 50 201 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill 47 201 -28 48 201 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 -24 45 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 -23 41 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill 45 201 -21 45 201 -16 minecraft:red_sand
execute if score #zs room matches 1 run fill 46 201 -15 47 201 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill 47 201 -14 47 201 -12 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 -13 41 201 -11 minecraft:red_sand
execute if score #zs room matches 1 run fill 45 201 -13 46 201 -12 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 -12 44 201 -11 minecraft:red_sand
execute if score #zs room matches 1 run fill 45 201 -11 45 201 -11 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 -39 44 201 -38 minecraft:sandstone
execute if score #zs room matches 1 run fill 41 202 -39 44 202 -38 minecraft:red_sand
execute if score #zs room matches 1 run fill 44 201 -21 44 201 -13 minecraft:sandstone
execute if score #zs room matches 1 run fill 44 202 -21 44 202 -13 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 -18 43 201 -14 minecraft:sandstone
execute if score #zs room matches 1 run fill 41 202 -18 43 202 -14 minecraft:red_sand
execute if score #zs room matches 1 run fill 45 201 -15 45 201 -14 minecraft:sandstone
execute if score #zs room matches 1 run fill 45 202 -15 45 202 -14 minecraft:red_sand
execute if score #zs room matches 1 run fill 46 201 -14 46 201 -14 minecraft:sandstone
execute if score #zs room matches 1 run fill 46 202 -14 46 202 -14 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 -13 43 201 -13 minecraft:sandstone
execute if score #zs room matches 1 run fill 42 202 -13 43 202 -13 minecraft:red_sand
execute if score #zs room matches 1 run fill 48 201 -30 48 206 -29 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 48 207 -30 48 207 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill 47 201 -30 47 206 -29 minecraft:terracotta
execute if score #zs room matches 1 run fill 47 207 -30 47 207 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 -21 43 207 -19 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 42 208 -21 43 208 -19 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 -21 41 207 -19 minecraft:terracotta
execute if score #zs room matches 1 run fill 41 208 -21 41 208 -19 minecraft:red_sand
execute if score #zs room matches 1 run fill 52 186 -31 57 199 -26 minecraft:sandstone
execute if score #zs room matches 1 run fill 49 186 -15 54 199 -9 minecraft:sandstone
execute if score #zs room matches 1 run fill 53 186 -30 56 186 -27 minecraft:sandstone
execute if score #zs room matches 1 run fill 53 187 -30 56 188 -27 minecraft:sand
execute if score #zs room matches 1 run fill 53 189 -30 56 201 -27 minecraft:air
execute if score #zs room matches 1 run fill 50 186 -14 53 186 -10 minecraft:sandstone
execute if score #zs room matches 1 run fill 50 187 -14 53 188 -10 minecraft:sand
execute if score #zs room matches 2 run fill 50 189 -14 53 201 -10 minecraft:air
execute if score #zs room matches 3 positioned 46 201 -11 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 4 positioned 57 201 -34 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned 43 203 -14 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 5 positioned 47 201 -35 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned 54 201 -36 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 5 positioned 46 201 -7 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 5 positioned 50 201 -39 run function rlk:room/prop/sd_pots
execute if score #zs room matches 5 positioned 52 201 -35 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned 57 201 -19 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 43 203 -16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 43 201 -33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 55 201 -38 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 56 201 -17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 56 201 -36 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 47 202 -12 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 41 203 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 42 201 -35 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 58 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 42 201 -3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 56 201 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 54 201 -7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 44 202 -24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 run setblock 41 209 -21 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 41 209 -20 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 41 209 -19 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 42 209 -21 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 42 209 -19 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 47 208 -29 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 48 208 -29 minecraft:dead_bush keep
return 6
