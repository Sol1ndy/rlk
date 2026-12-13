# 구역 건설 (normal8_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -20 18 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -20 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 1 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 12 200 -35 15 200 -33 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 7 200 -15 8 200 -12 minecraft:sand
execute if score #zs room matches 1 run fill 0 207 -32 0 208 -32 minecraft:terracotta
execute if score #zs room matches 1 run fill 0 204 -26 0 206 -26 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 204 -26 0 205 -23 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 0 202 -21 0 202 -21 minecraft:terracotta
execute if score #zs room matches 1 run fill 0 202 -27 0 202 -23 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 202 -24 19 204 -21 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 19 205 -38 19 208 -37 minecraft:terracotta
execute if score #zs room matches 1 run fill 19 205 -29 19 206 -29 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 19 208 -36 19 210 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill 15 202 -40 18 205 -40 minecraft:sandstone
execute if score #zs room matches 1 run fill 5 201 -40 7 201 -40 minecraft:terracotta
execute if score #zs room matches 1 run fill 16 202 -40 17 204 -40 minecraft:sandstone
execute if score #zs room matches 1 run fill 5 210 -40 9 210 -40 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 16 207 -40 17 208 -40 minecraft:sandstone
execute if score #zs room matches 1 run fill 15 203 -40 19 206 -40 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 202 -18 0 203 -16 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 201 -13 0 204 -9 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 0 209 -10 0 209 -8 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 0 202 -17 0 204 -17 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 207 -14 0 210 -9 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 201 -2 19 203 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 19 207 -13 19 207 -9 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 206 -18 19 208 -16 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 19 209 -15 19 210 -15 minecraft:terracotta
execute if score #zs room matches 1 run fill 19 201 -10 19 201 -6 minecraft:terracotta
execute if score #zs room matches 1 run fill 0 207 4 0 207 4 minecraft:terracotta
execute if score #zs room matches 1 run fill 0 203 7 0 204 12 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 0 207 13 0 210 17 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 0 208 2 0 208 7 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 19 201 4 19 201 6 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 19 209 5 19 210 8 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 19 204 4 19 204 8 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 19 208 12 19 210 13 minecraft:terracotta
execute if score #zs room matches 1 run fill 14 204 19 19 204 19 minecraft:terracotta
execute if score #zs room matches 1 run fill 2 206 19 7 207 19 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 13 204 19 18 205 19 minecraft:terracotta
execute if score #zs room matches 1 run fill 2 202 19 4 203 19 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 3 210 19 6 210 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 1 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 -20 18 210 -1 minecraft:air
execute if score #zs room matches 1 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 1 run fill 1 201 -39 1 201 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill 7 201 -39 7 201 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 -37 10 201 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 -36 2 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 -36 6 201 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 -36 11 201 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 -35 4 201 -34 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 -35 11 201 -30 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 -33 3 201 -30 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 -30 10 201 -30 minecraft:red_sand
execute if score #zs room matches 1 run fill 15 201 -13 18 201 -12 minecraft:red_sand
execute if score #zs room matches 1 run fill 15 201 -11 15 201 -6 minecraft:red_sand
execute if score #zs room matches 1 run fill 18 201 -11 18 201 -11 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 -5 14 201 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 -4 9 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill 18 201 -3 18 201 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 15 201 -2 17 201 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 -1 9 201 2 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 0 12 201 0 minecraft:red_sand
execute if score #zs room matches 1 run fill 14 201 0 16 201 0 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 1 10 201 1 minecraft:red_sand
execute if score #zs room matches 1 run fill 16 201 1 17 201 2 minecraft:red_sand
execute if score #zs room matches 1 run fill 17 201 3 17 201 5 minecraft:red_sand
execute if score #zs room matches 1 run fill 16 201 4 16 201 5 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 5 10 201 5 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 5 15 201 5 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 6 11 201 6 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 7 11 201 7 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 -39 6 201 -37 minecraft:sandstone
execute if score #zs room matches 1 run fill 2 202 -39 6 202 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 -36 5 201 -36 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 202 -36 5 202 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill 7 201 -36 9 201 -36 minecraft:sandstone
execute if score #zs room matches 1 run fill 7 202 -36 9 202 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 -35 5 201 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill 5 202 -35 5 202 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 -35 10 201 -35 minecraft:sandstone
execute if score #zs room matches 1 run fill 8 202 -35 10 202 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 -34 10 201 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill 10 202 -34 10 202 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 -33 4 201 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill 4 202 -33 4 202 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 -31 9 201 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill 6 202 -31 9 202 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill 16 201 -11 17 201 -3 minecraft:sandstone
execute if score #zs room matches 1 run fill 16 202 -11 17 202 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill 18 201 -10 18 201 -4 minecraft:sandstone
execute if score #zs room matches 1 run fill 18 202 -10 18 202 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill 15 201 -5 15 201 -3 minecraft:sandstone
execute if score #zs room matches 1 run fill 15 202 -5 15 202 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 -4 14 201 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill 10 202 -4 14 202 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 13 201 0 13 201 4 minecraft:sandstone
execute if score #zs room matches 1 run fill 13 202 0 13 202 4 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 1 12 201 1 minecraft:sandstone
execute if score #zs room matches 1 run fill 11 202 1 12 202 1 minecraft:red_sand
execute if score #zs room matches 1 run fill 14 201 1 15 201 4 minecraft:sandstone
execute if score #zs room matches 1 run fill 14 202 1 15 202 4 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 2 12 201 4 minecraft:sandstone
execute if score #zs room matches 1 run fill 12 202 2 12 202 4 minecraft:red_sand
execute if score #zs room matches 1 run fill 16 201 3 16 201 3 minecraft:sandstone
execute if score #zs room matches 1 run fill 16 202 3 16 202 3 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 4 11 201 5 minecraft:sandstone
execute if score #zs room matches 1 run fill 11 202 4 11 202 5 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 -34 9 202 -32 minecraft:sandstone
execute if score #zs room matches 1 run fill 8 203 -34 9 203 -32 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 -33 7 202 -32 minecraft:sandstone
execute if score #zs room matches 1 run fill 6 203 -33 7 203 -32 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 -35 7 207 -34 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 6 208 -35 7 208 -34 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 -17 8 207 -16 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 8 208 -17 8 208 -16 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 2 11 207 3 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 10 208 2 11 208 3 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 3 9 207 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 9 208 3 9 208 4 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 4 10 207 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 10 208 4 10 208 4 minecraft:red_sand
execute if score #zs room matches 1 run fill 10 201 18 11 207 18 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 10 208 18 11 208 18 minecraft:red_sand
execute if score #zs room matches 1 run fill 9 201 -17 9 207 -16 minecraft:terracotta
execute if score #zs room matches 1 run fill 9 208 -17 9 208 -16 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 18 14 207 18 minecraft:terracotta
execute if score #zs room matches 1 run fill 12 208 18 14 208 18 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 186 -28 6 199 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill 8 186 -28 12 199 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill 14 186 -28 19 199 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill 5 186 -27 9 199 -23 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 186 -27 5 186 -23 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 187 -27 5 188 -23 minecraft:sand
execute if score #zs room matches 1 run fill 1 189 -27 5 201 -23 minecraft:air
execute if score #zs room matches 1 run fill 9 186 -27 11 186 -23 minecraft:sandstone
execute if score #zs room matches 1 run fill 9 187 -27 11 188 -23 minecraft:sand
execute if score #zs room matches 1 run fill 9 189 -27 11 201 -23 minecraft:air
execute if score #zs room matches 1 run fill 15 186 -27 18 186 -23 minecraft:sandstone
execute if score #zs room matches 1 run fill 15 187 -27 18 188 -23 minecraft:sand
execute if score #zs room matches 1 run fill 15 189 -27 18 201 -23 minecraft:air
execute if score #zs room matches 1 run fill 6 186 -26 8 186 -24 minecraft:sandstone
execute if score #zs room matches 1 run fill 6 187 -26 8 188 -24 minecraft:sand
execute if score #zs room matches 2 run fill 6 189 -26 8 201 -24 minecraft:air
execute if score #zs room matches 3 positioned 4 201 -2 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 4 positioned 15 202 -8 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned 14 201 -19 run function rlk:room/prop/sd_palm
execute if score #zs room matches 6 positioned 15 201 11 run function rlk:room/prop/sd_pots
execute if score #zs room matches 7 positioned 15 201 -36 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 7 positioned 5 203 -31 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 7 positioned 9 201 -39 run function rlk:room/prop/sd_rock
execute if score #zs room matches 7 positioned 13 201 15 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned 18 201 15 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 7 positioned 12 201 -33 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 7 positioned 13 203 -1 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned 3 201 17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 17 201 18 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 6 203 -38 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 16 201 8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 18 201 17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 2 201 -8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 14 201 6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 17 203 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 7 202 -38 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 9 201 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 12 201 6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 10 201 15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 4 201 -12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 18 201 -37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 10 202 5 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned 3 203 -38 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 9 202 -37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 6 201 13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned 14 201 16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 run setblock 7 209 -34 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 8 209 -17 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 10 209 2 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 10 209 4 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 11 209 2 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 12 209 18 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock 13 209 18 minecraft:dead_bush keep
return 8
