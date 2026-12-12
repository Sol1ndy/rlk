# 구역 건설 (levelup1_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -40 -21 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -39 -21 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -21 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:red_sand
execute if score #zs room matches 2 run fill -40 201 -20 -40 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -39 201 -1 -22 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:red_sand
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -20 201 -21 -2 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -36 200 -5 -34 200 -2 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill -35 200 -6 -34 200 -4 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill -38 200 -4 -34 200 -3 minecraft:sandstone
execute if score #zs room matches 4 run fill -31 200 -28 -28 200 -25 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill -9 200 -36 -7 200 -35 minecraft:sandstone
execute if score #zs room matches 4 run fill -37 200 -6 -34 200 -5 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -40 203 -35 -40 205 -31 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -40 207 -39 -40 208 -37 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -40 203 -39 -40 203 -38 minecraft:sandstone
execute if score #zs room matches 4 run fill -27 201 -40 -24 203 -40 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -34 202 -40 -29 204 -40 minecraft:sandstone
execute if score #zs room matches 4 run fill -33 201 -40 -29 204 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -39 201 -40 -38 201 -40 minecraft:sandstone
execute if score #zs room matches 4 run fill -40 207 -4 -40 209 -1 minecraft:terracotta
execute if score #zs room matches 4 run fill -40 203 -19 -40 203 -16 minecraft:terracotta
execute if score #zs room matches 4 run fill -40 203 -18 -40 205 -13 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -21 207 -20 -21 210 -17 minecraft:sandstone
execute if score #zs room matches 4 run fill -21 206 -14 -21 209 -13 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill -21 205 -6 -21 206 -3 minecraft:sandstone
execute if score #zs room matches 4 run fill -32 201 -1 -28 203 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -35 202 -1 -31 204 -1 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -37 201 -1 -36 201 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -26 202 -1 -25 203 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -31 206 -1 -31 206 -1 minecraft:terracotta
execute if score #zs room matches 4 run fill -1 201 -37 -1 203 -34 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -1 210 -31 -1 210 -31 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -1 208 -27 -1 210 -23 minecraft:sandstone
execute if score #zs room matches 4 run fill -1 206 -38 -1 206 -34 minecraft:sandstone
execute if score #zs room matches 4 run fill -10 207 -40 -6 209 -40 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill -5 210 -40 -5 210 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -8 210 -21 -3 210 -21 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -15 209 -21 -12 209 -21 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -39 -21 210 -21 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -37 201 -39 -36 201 -37 minecraft:red_sand
execute if score #zs room matches 4 run fill -28 201 -39 -22 201 -38 minecraft:red_sand
execute if score #zs room matches 4 run fill -21 201 -38 -21 201 -34 minecraft:red_sand
execute if score #zs room matches 4 run fill -28 201 -37 -26 201 -35 minecraft:red_sand
execute if score #zs room matches 4 run fill -23 201 -37 -22 201 -34 minecraft:red_sand
execute if score #zs room matches 4 run fill -36 201 -36 -35 201 -36 minecraft:red_sand
execute if score #zs room matches 4 run fill -29 201 -36 -29 201 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill -35 201 -35 -30 201 -35 minecraft:red_sand
execute if score #zs room matches 5 run fill -25 201 -35 -24 201 -34 minecraft:red_sand
execute if score #zs room matches 5 run fill -16 201 -34 -14 201 -32 minecraft:red_sand
execute if score #zs room matches 5 run fill -22 201 -33 -22 201 -33 minecraft:red_sand
execute if score #zs room matches 5 run fill -17 201 -33 -17 201 -27 minecraft:red_sand
execute if score #zs room matches 5 run fill -13 201 -33 -10 201 -33 minecraft:red_sand
execute if score #zs room matches 5 run fill -18 201 -32 -18 201 -28 minecraft:red_sand
execute if score #zs room matches 5 run fill -10 201 -32 -9 201 -32 minecraft:red_sand
execute if score #zs room matches 5 run fill -19 201 -31 -19 201 -29 minecraft:red_sand
execute if score #zs room matches 5 run fill -16 201 -31 -15 201 -29 minecraft:red_sand
execute if score #zs room matches 5 run fill -9 201 -31 -9 201 -28 minecraft:red_sand
execute if score #zs room matches 5 run fill -16 201 -28 -16 201 -28 minecraft:red_sand
execute if score #zs room matches 5 run fill -14 201 -28 -14 201 -28 minecraft:red_sand
execute if score #zs room matches 5 run fill -10 201 -28 -10 201 -27 minecraft:red_sand
execute if score #zs room matches 5 run fill -13 201 -27 -11 201 -27 minecraft:red_sand
execute if score #zs room matches 5 run fill -24 201 -26 -22 201 -25 minecraft:red_sand
execute if score #zs room matches 5 run fill -16 201 -26 -16 201 -26 minecraft:red_sand
execute if score #zs room matches 5 run fill -14 201 -26 -14 201 -26 minecraft:red_sand
execute if score #zs room matches 5 run fill -26 201 -25 -25 201 -24 minecraft:red_sand
execute if score #zs room matches 5 run fill -21 201 -25 -20 201 -24 minecraft:red_sand
execute if score #zs room matches 5 run fill -27 201 -24 -27 201 -21 minecraft:red_sand
execute if score #zs room matches 5 run fill -24 201 -24 -24 201 -24 minecraft:red_sand
execute if score #zs room matches 5 run fill -22 201 -24 -22 201 -24 minecraft:red_sand
execute if score #zs room matches 5 run fill -19 201 -24 -19 201 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill -28 201 -23 -28 201 -17 minecraft:red_sand
execute if score #zs room matches 5 run fill -26 201 -23 -26 201 -23 minecraft:red_sand
execute if score #zs room matches 5 run fill -20 201 -23 -20 201 -23 minecraft:red_sand
execute if score #zs room matches 5 run fill -18 201 -23 -18 201 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill -29 201 -21 -29 201 -19 minecraft:red_sand
execute if score #zs room matches 5 run fill -27 201 -19 -27 201 -16 minecraft:red_sand
execute if score #zs room matches 5 run fill -26 201 -17 -26 201 -15 minecraft:red_sand
execute if score #zs room matches 5 run fill -25 201 -16 -24 201 -15 minecraft:red_sand
execute if score #zs room matches 5 run fill -22 201 -16 -22 201 -14 minecraft:red_sand
execute if score #zs room matches 5 run fill -23 201 -15 -23 201 -14 minecraft:red_sand
execute if score #zs room matches 5 run fill -24 201 -14 -24 201 -14 minecraft:red_sand
execute if score #zs room matches 5 run fill -36 201 -13 -34 201 -13 minecraft:red_sand
execute if score #zs room matches 5 run fill -24 201 -11 -22 201 -11 minecraft:red_sand
execute if score #zs room matches 5 run fill -26 201 -10 -25 201 -10 minecraft:red_sand
execute if score #zs room matches 5 run fill -26 201 -9 -26 201 -9 minecraft:red_sand
execute if score #zs room matches 5 run fill -27 201 -8 -27 201 -4 minecraft:red_sand
execute if score #zs room matches 5 run fill -26 201 -3 -26 201 -2 minecraft:red_sand
execute if score #zs room matches 5 run fill -25 201 -2 -25 201 -2 minecraft:red_sand
execute if score #zs room matches 5 run fill -35 201 -39 -29 201 -37 minecraft:sandstone
execute if score #zs room matches 5 run fill -35 202 -39 -29 202 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill -34 201 -36 -30 201 -36 minecraft:sandstone
execute if score #zs room matches 5 run fill -34 202 -36 -30 202 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill -13 201 -32 -11 201 -28 minecraft:sandstone
execute if score #zs room matches 5 run fill -13 202 -32 -11 202 -28 minecraft:red_sand
execute if score #zs room matches 5 run fill -14 201 -31 -14 201 -29 minecraft:sandstone
execute if score #zs room matches 5 run fill -14 202 -31 -14 202 -29 minecraft:red_sand
execute if score #zs room matches 5 run fill -10 201 -31 -10 201 -29 minecraft:sandstone
execute if score #zs room matches 5 run fill -10 202 -31 -10 202 -29 minecraft:red_sand
execute if score #zs room matches 5 run fill -23 201 -24 -23 201 -16 minecraft:sandstone
execute if score #zs room matches 5 run fill -23 202 -24 -23 202 -16 minecraft:red_sand
execute if score #zs room matches 5 run fill -25 201 -23 -24 201 -17 minecraft:sandstone
execute if score #zs room matches 5 run fill -25 202 -23 -24 202 -17 minecraft:red_sand
execute if score #zs room matches 5 run fill -22 201 -23 -21 201 -21 minecraft:sandstone
execute if score #zs room matches 5 run fill -22 202 -23 -21 202 -21 minecraft:red_sand
execute if score #zs room matches 5 run fill -26 201 -22 -26 201 -18 minecraft:sandstone
execute if score #zs room matches 5 run fill -26 202 -22 -26 202 -18 minecraft:red_sand
execute if score #zs room matches 5 run fill -20 201 -22 -20 201 -22 minecraft:sandstone
execute if score #zs room matches 5 run fill -20 202 -22 -20 202 -22 minecraft:red_sand
execute if score #zs room matches 5 run fill -27 201 -20 -27 201 -20 minecraft:sandstone
execute if score #zs room matches 5 run fill -27 202 -20 -27 202 -20 minecraft:red_sand
execute if score #zs room matches 5 run fill -22 201 -20 -22 201 -17 minecraft:sandstone
execute if score #zs room matches 5 run fill -22 202 -20 -22 202 -17 minecraft:red_sand
execute if score #zs room matches 5 run fill -35 201 -14 -35 201 -14 minecraft:sandstone
execute if score #zs room matches 5 run fill -35 202 -14 -35 202 -14 minecraft:red_sand
execute if score #zs room matches 5 run fill -24 201 -10 -22 201 -10 minecraft:sandstone
execute if score #zs room matches 5 run fill -24 202 -10 -22 202 -10 minecraft:red_sand
execute if score #zs room matches 5 run fill -25 201 -9 -23 201 -9 minecraft:sandstone
execute if score #zs room matches 5 run fill -25 202 -9 -23 202 -9 minecraft:red_sand
execute if score #zs room matches 5 run fill -26 201 -8 -25 201 -7 minecraft:sandstone
execute if score #zs room matches 5 run fill -26 202 -8 -25 202 -7 minecraft:red_sand
execute if score #zs room matches 5 run fill -26 201 -6 -26 201 -4 minecraft:sandstone
execute if score #zs room matches 5 run fill -26 202 -6 -26 202 -4 minecraft:red_sand
execute if score #zs room matches 5 run fill -25 201 -5 -25 201 -3 minecraft:sandstone
execute if score #zs room matches 5 run fill -25 202 -5 -25 202 -3 minecraft:red_sand
execute if score #zs room matches 5 run fill -24 201 -3 -23 201 -2 minecraft:sandstone
execute if score #zs room matches 5 run fill -24 202 -3 -23 202 -2 minecraft:red_sand
execute if score #zs room matches 5 run fill -22 201 -2 -22 201 -2 minecraft:sandstone
execute if score #zs room matches 5 run fill -22 202 -2 -22 202 -2 minecraft:red_sand
execute if score #zs room matches 5 run fill -36 201 -14 -36 201 -14 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -36 202 -14 -36 202 -14 minecraft:red_sand
execute if score #zs room matches 5 run fill -34 201 -14 -34 201 -14 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -34 202 -14 -34 202 -14 minecraft:red_sand
execute if score #zs room matches 5 run fill -22 201 -9 -22 202 -8 minecraft:sandstone
execute if score #zs room matches 5 run fill -22 203 -9 -22 203 -8 minecraft:red_sand
execute if score #zs room matches 5 run fill -24 201 -8 -23 202 -8 minecraft:sandstone
execute if score #zs room matches 5 run fill -24 203 -8 -23 203 -8 minecraft:red_sand
execute if score #zs room matches 5 run fill -25 201 -6 -25 202 -6 minecraft:sandstone
execute if score #zs room matches 5 run fill -25 203 -6 -25 203 -6 minecraft:red_sand
execute if score #zs room matches 5 run fill -22 201 -3 -22 202 -3 minecraft:sandstone
execute if score #zs room matches 5 run fill -22 203 -3 -22 203 -3 minecraft:red_sand
execute if score #zs room matches 5 run fill -39 201 -18 -32 202 -17 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -39 203 -18 -32 203 -17 minecraft:red_sand
execute if score #zs room matches 5 run fill -39 201 -16 -34 202 -15 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -39 203 -16 -34 203 -15 minecraft:red_sand
execute if score #zs room matches 5 run fill -33 201 -16 -32 202 -15 minecraft:terracotta
execute if score #zs room matches 5 run fill -33 203 -16 -32 203 -15 minecraft:red_sand
execute if score #zs room matches 5 run fill -31 201 -8 -30 206 -7 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -31 207 -8 -30 207 -7 minecraft:red_sand
execute if score #zs room matches 5 run fill -32 201 -7 -32 206 -7 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -32 207 -7 -32 207 -7 minecraft:red_sand
execute if score #zs room matches 5 run fill -32 201 -6 -31 206 -6 minecraft:terracotta
execute if score #zs room matches 5 run fill -32 207 -6 -31 207 -6 minecraft:red_sand
execute if score #zs room matches 5 run fill -13 201 -39 -11 207 -39 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -13 208 -39 -11 208 -39 minecraft:red_sand
execute if score #zs room matches 5 run fill -25 201 -37 -24 207 -37 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -25 208 -37 -24 208 -37 minecraft:red_sand
execute if score #zs room matches 5 run fill -24 201 -36 -24 207 -36 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -24 208 -36 -24 208 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill -16 201 -27 -16 207 -27 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -16 208 -27 -16 208 -27 minecraft:red_sand
execute if score #zs room matches 5 run fill -15 201 -26 -15 207 -26 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -15 208 -26 -15 208 -26 minecraft:red_sand
execute if score #zs room matches 5 run fill -24 201 -7 -22 207 -4 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -24 208 -7 -22 208 -4 minecraft:red_sand
execute if score #zs room matches 5 run fill -25 201 -36 -25 207 -36 minecraft:terracotta
execute if score #zs room matches 5 run fill -25 208 -36 -25 208 -36 minecraft:red_sand
execute if score #zs room matches 5 run fill -15 201 -28 -15 207 -27 minecraft:terracotta
execute if score #zs room matches 5 run fill -15 208 -28 -15 208 -27 minecraft:red_sand
execute if score #zs room matches 5 run fill -14 201 -27 -14 207 -27 minecraft:terracotta
execute if score #zs room matches 5 run fill -14 208 -27 -14 208 -27 minecraft:red_sand
execute if score #zs room matches 5 positioned -35 202 -35 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned -35 201 -12 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned -33 203 -39 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned -10 201 -26 run function rlk:room/prop/sd_pots
execute if score #zs room matches 5 positioned -8 201 -28 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned -29 201 -24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -16 201 -23 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -25 201 -14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -36 201 -25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -3 201 -36 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -5 201 -37 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -21 203 -23 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -28 202 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -31 201 -19 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -29 201 -10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -33 201 -8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -8 201 -30 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -4 201 -23 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -23 203 -3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -30 201 -4 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -13 201 -36 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -29 201 -31 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 run setblock -31 208 -7 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -25 209 -37 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -24 209 -6 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -23 209 -7 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -23 209 -5 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -22 209 -6 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -22 209 -4 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -15 209 -27 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -15 209 -26 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -11 209 -39 minecraft:dead_bush keep
execute if score #zs room matches 6 positioned -32 204 -15 run function rlk:room/prop/sd_obelisk
return 6
