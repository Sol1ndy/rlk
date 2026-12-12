# 구역 건설 (normal7_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -39 -2 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -2 209 -21 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -2 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -20 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 1 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -6 200 4 -5 200 5 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -6 200 12 -3 200 14 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 201 -24 -20 201 -23 minecraft:terracotta
execute if score #zs room matches 1 run fill -20 202 -34 -20 205 -32 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 207 -25 -20 209 -24 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 201 -21 -20 201 -21 minecraft:terracotta
execute if score #zs room matches 1 run fill -20 206 -29 -20 209 -24 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -20 207 -36 -20 210 -33 minecraft:sandstone
execute if score #zs room matches 1 run fill -1 209 -28 -1 210 -25 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -1 202 -30 -1 202 -25 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -1 202 -40 -1 204 -38 minecraft:sandstone
execute if score #zs room matches 1 run fill -1 206 -32 -1 208 -27 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -1 201 -26 -1 204 -23 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -5 206 -40 -5 206 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -18 201 -40 -13 204 -40 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -3 201 -40 -1 202 -40 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -19 209 -40 -14 209 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -13 201 -40 -8 201 -40 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -20 206 -16 -20 209 -15 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -20 203 -17 -20 204 -15 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 204 -6 -20 206 -1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -20 208 -13 -20 208 -13 minecraft:sandstone
execute if score #zs room matches 1 run fill -1 208 -14 -1 209 -9 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -1 202 -9 -1 204 -9 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -1 207 -17 -1 210 -13 minecraft:terracotta
execute if score #zs room matches 1 run fill -1 204 -4 -1 206 -3 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -1 203 -20 -1 206 -19 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -20 203 1 -20 206 3 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -20 204 0 -20 206 5 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 206 1 -20 207 2 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -1 209 3 -1 210 4 minecraft:terracotta
execute if score #zs room matches 1 run fill -1 209 11 -1 209 12 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -1 208 13 -1 210 17 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -1 206 13 -1 208 14 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -2 205 19 -2 205 19 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -2 210 19 -2 210 19 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -16 203 19 -14 204 19 minecraft:terracotta
execute if score #zs room matches 1 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 -39 -2 210 -21 minecraft:air
execute if score #zs room matches 1 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 -20 -2 210 -1 minecraft:air
execute if score #zs room matches 1 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 1 run fill -3 201 -36 -3 201 -33 minecraft:red_sand
execute if score #zs room matches 1 run fill -2 201 -35 -2 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -7 201 -32 -4 201 -32 minecraft:red_sand
execute if score #zs room matches 1 run fill -6 201 -31 -6 201 -30 minecraft:red_sand
execute if score #zs room matches 1 run fill -5 201 -30 -2 201 -30 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 -22 -3 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 -21 -11 201 -18 minecraft:red_sand
execute if score #zs room matches 1 run fill -4 201 -21 -3 201 -20 minecraft:red_sand
execute if score #zs room matches 1 run fill -5 201 -20 -5 201 -18 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 -19 -19 201 -17 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 -19 -10 201 -17 minecraft:red_sand
execute if score #zs room matches 1 run fill -6 201 -19 -6 201 -17 minecraft:red_sand
execute if score #zs room matches 1 run fill -4 201 -19 -4 201 -19 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 -18 -12 201 -18 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 -18 -9 201 -18 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 -17 -12 201 -17 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 -16 -12 201 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 -15 -19 201 -13 minecraft:red_sand
execute if score #zs room matches 1 run fill -14 201 -15 -13 201 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 -14 -15 201 -12 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 -13 -17 201 -12 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 -12 -16 201 -12 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 -9 -15 201 -6 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 -8 -16 201 -6 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 -6 -17 201 -6 minecraft:red_sand
execute if score #zs room matches 1 run fill -5 201 -6 -5 201 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill -14 201 -5 -6 201 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 -4 -15 201 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -7 201 -4 -6 201 0 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 -3 -16 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -14 201 -2 -14 201 0 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 201 -2 -8 201 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 -1 -12 201 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 0 -13 201 3 minecraft:red_sand
execute if score #zs room matches 1 run fill -5 201 0 -5 201 3 minecraft:red_sand
execute if score #zs room matches 1 run fill -6 201 1 -6 201 3 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 4 -12 201 7 minecraft:red_sand
execute if score #zs room matches 1 run fill -7 201 4 -7 201 6 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 201 5 -8 201 7 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 6 -9 201 7 minecraft:red_sand
execute if score #zs room matches 1 run fill -2 201 -34 -2 201 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill -2 202 -34 -2 202 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill -3 201 -32 -3 201 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill -3 202 -32 -3 202 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill -5 201 -31 -4 201 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill -5 202 -31 -4 202 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 -21 -5 201 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill -10 202 -21 -5 202 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 -20 -6 201 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill -10 202 -20 -6 202 -20 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 -19 -7 201 -19 minecraft:sandstone
execute if score #zs room matches 1 run fill -9 202 -19 -7 202 -19 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 -17 -14 201 -16 minecraft:sandstone
execute if score #zs room matches 1 run fill -18 202 -17 -14 202 -16 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 -16 -19 201 -16 minecraft:sandstone
execute if score #zs room matches 1 run fill -19 202 -16 -19 202 -16 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 -16 -13 201 -16 minecraft:sandstone
execute if score #zs room matches 1 run fill -13 202 -16 -13 202 -16 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 -15 -15 201 -15 minecraft:sandstone
execute if score #zs room matches 1 run fill -18 202 -15 -15 202 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 -14 -16 201 -14 minecraft:sandstone
execute if score #zs room matches 1 run fill -18 202 -14 -16 202 -14 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 -13 -16 201 -13 minecraft:sandstone
execute if score #zs room matches 1 run fill -16 202 -13 -16 202 -13 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 -5 -15 201 -5 minecraft:sandstone
execute if score #zs room matches 1 run fill -15 202 -5 -15 202 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -14 201 -4 -8 201 -3 minecraft:sandstone
execute if score #zs room matches 1 run fill -14 202 -4 -8 202 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 -2 -9 201 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill -13 202 -2 -9 202 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 -1 -9 201 2 minecraft:sandstone
execute if score #zs room matches 1 run fill -11 202 -1 -9 202 2 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 0 -12 201 3 minecraft:sandstone
execute if score #zs room matches 1 run fill -12 202 0 -12 202 3 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 201 0 -8 201 2 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 202 0 -8 202 2 minecraft:red_sand
execute if score #zs room matches 1 run fill -7 201 1 -7 201 3 minecraft:sandstone
execute if score #zs room matches 1 run fill -7 202 1 -7 202 3 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 3 -10 201 5 minecraft:sandstone
execute if score #zs room matches 1 run fill -11 202 3 -10 202 5 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 5 -9 201 5 minecraft:sandstone
execute if score #zs room matches 1 run fill -9 202 5 -9 202 5 minecraft:red_sand
execute if score #zs room matches 1 run fill -3 201 -9 -2 205 -9 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -3 206 -9 -2 206 -9 minecraft:red_sand
execute if score #zs room matches 1 run fill -3 201 -8 -2 205 -5 minecraft:terracotta
execute if score #zs room matches 1 run fill -3 206 -8 -2 206 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 201 -18 -7 206 -17 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -8 207 -18 -7 207 -17 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 -17 -9 206 -16 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -9 207 -17 -9 207 -16 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 201 -16 -8 206 -16 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -8 207 -16 -8 207 -16 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 -4 -16 206 -4 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -17 207 -4 -16 207 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 -5 -16 206 -5 minecraft:terracotta
execute if score #zs room matches 1 run fill -17 207 -5 -16 207 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 3 -8 207 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -9 208 3 -8 208 4 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 186 -40 -13 199 -34 minecraft:sandstone
execute if score #zs room matches 1 run fill -17 186 -32 -13 199 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 186 -28 -16 199 -24 minecraft:sandstone
execute if score #zs room matches 1 run fill -14 186 -28 -10 199 -24 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 186 -28 -1 199 -24 minecraft:sandstone
execute if score #zs room matches 1 run fill -16 186 -39 -14 186 -35 minecraft:sandstone
execute if score #zs room matches 1 run fill -16 187 -39 -14 188 -35 minecraft:sand
execute if score #zs room matches 1 run fill -16 189 -39 -14 201 -35 minecraft:air
execute if score #zs room matches 1 run fill -16 186 -31 -14 186 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill -16 187 -31 -14 188 -21 minecraft:sand
execute if score #zs room matches 1 run fill -16 189 -31 -14 201 -21 minecraft:air
execute if score #zs room matches 1 run fill -19 186 -27 -17 186 -25 minecraft:sandstone
execute if score #zs room matches 1 run fill -19 187 -27 -17 188 -25 minecraft:sand
execute if score #zs room matches 1 run fill -19 189 -27 -17 201 -25 minecraft:air
execute if score #zs room matches 1 run fill -13 186 -27 -11 186 -25 minecraft:sandstone
execute if score #zs room matches 1 run fill -13 187 -27 -11 188 -25 minecraft:sand
execute if score #zs room matches 1 run fill -13 189 -27 -11 201 -25 minecraft:air
execute if score #zs room matches 1 run fill -7 186 -27 -2 186 -25 minecraft:sandstone
execute if score #zs room matches 1 run fill -7 187 -27 -2 188 -25 minecraft:sand
execute if score #zs room matches 2 run fill -7 189 -27 -2 201 -25 minecraft:air
execute if score #zs room matches 3 positioned -14 201 6 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 4 positioned -4 201 -2 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 5 positioned -13 202 -5 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 6 positioned -7 202 -5 run function rlk:room/prop/sd_pots
execute if score #zs room matches 7 positioned -5 202 -19 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned -16 201 16 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 8 positioned -8 201 -36 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 8 positioned -12 201 11 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 8 positioned -8 201 16 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned -9 201 -24 run function rlk:room/prop/sd_pots
execute if score #zs room matches 8 positioned -18 201 -30 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -11 201 -16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -7 201 -14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -11 203 -2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -4 201 2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -10 201 -34 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -4 201 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -6 201 -11 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -16 201 -38 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -9 201 -34 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -5 202 -19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -2 201 -17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -7 202 0 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -2 201 13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -6 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -17 203 -17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -18 201 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -2 201 -26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -19 201 -29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 run setblock -9 208 -17 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -9 209 3 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -7 208 -17 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -3 207 -5 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -2 207 -9 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -2 207 -7 minecraft:dead_bush keep
return 9
