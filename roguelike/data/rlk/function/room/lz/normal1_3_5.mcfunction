# 구역 건설 (normal1_3, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -2 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -20 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -12 200 -38 -8 200 -37 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -4 200 -26 -2 200 -24 minecraft:sandstone
execute if score #zs room matches 1 run fill -19 200 -39 -17 200 -38 minecraft:sand
execute if score #zs room matches 1 run fill -18 200 -15 -16 200 -12 minecraft:sand
execute if score #zs room matches 1 run fill -19 200 -7 -15 200 -6 minecraft:sand
execute if score #zs room matches 1 run fill -20 207 -36 -20 207 -32 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 204 -33 -20 206 -28 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 206 -30 -20 206 -30 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 201 -38 -20 201 -35 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -1 201 -28 -1 201 -23 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -1 201 -27 -1 203 -22 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -1 201 -26 -1 203 -26 minecraft:sandstone
execute if score #zs room matches 1 run fill -1 206 -26 -1 208 -25 minecraft:sandstone
execute if score #zs room matches 1 run fill -1 203 -23 -1 203 -22 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -1 207 -26 -1 209 -25 minecraft:sandstone
execute if score #zs room matches 1 run fill -18 205 -40 -14 208 -40 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -15 208 -40 -11 208 -40 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -11 207 -40 -9 210 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -20 209 -7 -20 210 -4 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 202 -15 -20 203 -13 minecraft:terracotta
execute if score #zs room matches 1 run fill -20 210 -16 -20 210 -14 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -1 205 -8 -1 205 -3 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -1 207 -10 -1 209 -6 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -1 201 -3 -1 201 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -1 204 -4 -1 207 -4 minecraft:terracotta
execute if score #zs room matches 1 run fill -1 209 -18 -1 210 -15 minecraft:sandstone
execute if score #zs room matches 1 run fill -7 206 -1 -2 207 -1 minecraft:terracotta
execute if score #zs room matches 1 run fill -10 204 -1 -6 206 -1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -13 206 -1 -10 209 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 202 -1 -16 204 -1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 -39 -2 210 -21 minecraft:air
execute if score #zs room matches 1 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 -20 -2 210 -2 minecraft:air
execute if score #zs room matches 1 run fill -12 201 -34 -10 201 -34 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 -33 -12 201 -33 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 -33 -10 201 -32 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 -32 -13 201 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 -31 -9 201 -28 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 -28 -10 201 -28 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 -11 -11 201 -11 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 -10 -9 201 -10 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 -9 -12 201 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 -9 -9 201 -8 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 201 -8 -8 201 -6 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 -5 -9 201 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 -4 -10 201 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 -3 -11 201 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 -33 -11 201 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill -11 202 -33 -11 202 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 -32 -12 201 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill -12 202 -32 -12 202 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 -31 -10 201 -29 minecraft:sandstone
execute if score #zs room matches 1 run fill -10 202 -31 -10 202 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 -9 -10 201 -8 minecraft:sandstone
execute if score #zs room matches 1 run fill -11 202 -9 -10 202 -8 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 -7 -11 201 -7 minecraft:sandstone
execute if score #zs room matches 1 run fill -11 202 -7 -11 202 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 -12 -8 206 -11 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -9 207 -12 -8 207 -11 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 -30 -11 207 -29 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -12 208 -30 -11 208 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 -7 -9 207 -6 minecraft:terracotta
execute if score #zs room matches 1 run fill -10 208 -7 -9 208 -6 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 -6 -11 207 -5 minecraft:terracotta
execute if score #zs room matches 1 run fill -11 208 -6 -11 208 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 -5 -10 207 -5 minecraft:terracotta
execute if score #zs room matches 1 run fill -10 208 -5 -10 208 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 186 -40 -1 199 -33 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 186 -9 -14 199 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill -7 186 -39 -2 186 -34 minecraft:sandstone
execute if score #zs room matches 1 run fill -7 187 -39 -2 188 -34 minecraft:sand
execute if score #zs room matches 1 run fill -7 189 -39 -2 201 -34 minecraft:air
execute if score #zs room matches 1 run fill -19 186 -8 -15 186 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill -19 187 -8 -15 188 -2 minecraft:sand
execute if score #zs room matches 2 run fill -19 189 -8 -15 201 -2 minecraft:air
execute if score #zs room matches 3 positioned -11 201 -15 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 4 positioned -16 201 -37 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned -16 201 -13 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 6 positioned -5 201 -24 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned -12 201 -25 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 6 positioned -2 201 -24 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned -9 201 -37 run function rlk:room/prop/sd_rock
execute if score #zs room matches 6 positioned -5 201 -2 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned -8 201 -13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -16 201 -7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -3 201 -26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -12 201 -26 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned -16 201 -5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -15 201 -7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -19 201 -39 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned -18 201 -6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned -4 201 -3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -13 202 -32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -13 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -5 201 -13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 run setblock -11 209 -29 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock -9 208 -12 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock -9 208 -11 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock -9 209 -7 minecraft:dead_bush keep
return 7
