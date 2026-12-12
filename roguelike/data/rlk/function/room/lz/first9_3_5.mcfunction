# 구역 건설 (first9_3, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -40 -21 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -39 -21 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -21 209 -21 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 201 -40 -2 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 201 -21 -2 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -11 200 -29 -8 200 -27 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -16 200 -33 -13 200 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill -10 200 -36 -6 200 -35 minecraft:sand
execute if score #zs room matches 1 run fill -7 200 -39 -6 200 -38 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -6 200 -39 -4 200 -38 minecraft:sandstone
execute if score #zs room matches 1 run fill -30 200 -5 -28 200 -2 minecraft:sand
execute if score #zs room matches 1 run fill -40 201 -36 -40 202 -31 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -40 202 -36 -40 203 -35 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -40 204 -35 -40 206 -34 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -29 206 -40 -28 209 -40 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -25 210 -40 -22 210 -40 minecraft:terracotta
execute if score #zs room matches 1 run fill -31 201 -40 -29 204 -40 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 203 -3 -40 205 -3 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 207 -18 -40 209 -15 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -21 202 -19 -21 205 -17 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -21 207 -8 -21 207 -6 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -21 201 -20 -21 203 -15 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -21 210 -4 -21 210 -3 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -21 201 -2 -21 201 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 202 -12 -21 202 -8 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -40 205 -1 -35 207 -1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -26 208 -1 -26 210 -1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -1 202 -35 -1 202 -32 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -1 202 -28 -1 204 -23 minecraft:terracotta
execute if score #zs room matches 1 run fill -1 209 -38 -1 210 -33 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -5 204 -40 -3 207 -40 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -12 203 -40 -10 206 -40 minecraft:terracotta
execute if score #zs room matches 1 run fill -15 208 -40 -11 210 -40 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -14 201 -40 -13 201 -40 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -11 207 -21 -11 210 -21 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -12 203 -21 -12 206 -21 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -39 -21 210 -21 minecraft:air
execute if score #zs room matches 1 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 1 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 1 run fill -39 201 -39 -38 201 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 -39 -29 201 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 -36 -37 201 -34 minecraft:red_sand
execute if score #zs room matches 1 run fill -31 201 -36 -31 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -38 201 -35 -38 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 -35 -32 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 -35 -30 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 -34 -35 201 -34 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 -27 -14 201 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -26 -18 201 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 -26 -14 201 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -25 -19 201 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill -14 201 -25 -14 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -21 201 -24 -20 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -21 201 -21 -21 201 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 -10 -35 201 -10 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 -9 -39 201 -9 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 -9 -33 201 -9 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 -8 -32 201 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 -7 -34 201 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 -6 -37 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 -39 -31 201 -37 minecraft:sandstone
execute if score #zs room matches 1 run fill -37 202 -39 -31 202 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 -36 -32 201 -36 minecraft:sandstone
execute if score #zs room matches 1 run fill -36 202 -36 -32 202 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 -25 -15 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill -15 202 -25 -15 202 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 -24 -19 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill -19 202 -24 -19 202 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 -24 -16 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill -16 202 -24 -16 202 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 -23 -17 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill -18 202 -23 -17 202 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -38 201 -9 -36 201 -8 minecraft:sandstone
execute if score #zs room matches 1 run fill -38 202 -9 -36 202 -8 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 -8 -39 201 -7 minecraft:sandstone
execute if score #zs room matches 1 run fill -39 202 -8 -39 202 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 -8 -34 201 -8 minecraft:sandstone
execute if score #zs room matches 1 run fill -35 202 -8 -34 202 -8 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 -7 -37 201 -7 minecraft:sandstone
execute if score #zs room matches 1 run fill -37 202 -7 -37 202 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill -38 201 -6 -38 201 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill -38 202 -6 -38 202 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -38 201 -7 -38 202 -7 minecraft:sandstone
execute if score #zs room matches 1 run fill -38 203 -7 -38 203 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 -6 -39 202 -5 minecraft:sandstone
execute if score #zs room matches 1 run fill -39 203 -6 -39 203 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -31 201 -10 -30 205 -9 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -31 206 -10 -30 206 -9 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 -39 -8 207 -39 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -11 208 -39 -8 208 -39 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 -26 -16 207 -25 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -17 208 -26 -16 208 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 -25 -18 207 -24 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -18 208 -25 -18 208 -24 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 -24 -17 207 -24 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -17 208 -24 -17 208 -24 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 -4 -39 207 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -39 208 -4 -39 208 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 -38 -8 207 -37 minecraft:terracotta
execute if score #zs room matches 1 run fill -11 208 -38 -8 208 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 186 -33 -7 199 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 186 -21 -33 199 -13 minecraft:sandstone
execute if score #zs room matches 1 run fill -11 186 -32 -8 186 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill -11 187 -32 -8 188 -22 minecraft:sand
execute if score #zs room matches 1 run fill -11 189 -32 -8 201 -22 minecraft:air
execute if score #zs room matches 1 run fill -39 186 -20 -34 186 -14 minecraft:sandstone
execute if score #zs room matches 1 run fill -39 187 -20 -34 188 -14 minecraft:sand
execute if score #zs room matches 2 run fill -39 189 -20 -34 201 -14 minecraft:air
execute if score #zs room matches 3 positioned -30 201 -21 run function rlk:room/prop/sd_palm
execute if score #zs room matches 4 positioned -24 201 -35 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned -22 201 -31 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 6 positioned -28 201 -22 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned -30 202 -36 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned -35 201 -27 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 8 positioned -25 201 -25 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned -23 201 -28 run function rlk:room/prop/sd_rock
execute if score #zs room matches 8 positioned -17 201 -29 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 8 positioned -17 201 -32 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 8 positioned -24 201 -22 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned -33 202 -7 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned -31 201 -14 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 8 positioned -33 201 -16 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned -24 201 -25 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -39 201 -28 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -5 201 -27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -24 201 -3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -25 201 -10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -10 201 -30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -24 201 -37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -3 201 -28 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -8 201 -35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -22 201 -38 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -4 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -35 202 -10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -11 201 -34 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -26 201 -34 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -32 201 -33 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -20 201 -29 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -25 201 -32 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 run setblock -18 209 -25 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -17 209 -25 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -10 209 -39 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -10 209 -37 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -8 209 -39 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -8 209 -37 minecraft:dead_bush keep
return 9
