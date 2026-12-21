# 구역 건설 (normal13_4, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -21 -41 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 -40 -21 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 201 -21 -21 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 201 -39 -21 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -40 209 -39 -21 209 -22 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 201 -40 -2 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 201 -21 -2 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -11 200 -34 -9 200 -33 minecraft:sandstone
execute if score #zs room matches 1 run fill -58 200 -27 -55 200 -24 minecraft:sandstone
execute if score #zs room matches 1 run fill -31 200 -28 -28 200 -27 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -60 201 -28 -60 202 -27 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -60 202 -29 -60 205 -27 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -60 206 -31 -60 208 -26 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 208 -38 -60 209 -37 minecraft:terracotta
execute if score #zs room matches 1 run fill -52 208 -40 -51 210 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -55 204 -40 -51 207 -40 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -44 202 -40 -42 204 -40 minecraft:terracotta
execute if score #zs room matches 1 run fill -42 207 -21 -42 207 -21 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -53 201 -21 -50 202 -21 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -54 202 -21 -50 204 -21 minecraft:terracotta
execute if score #zs room matches 1 run fill -57 203 -21 -56 203 -21 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -38 202 -40 -33 203 -40 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -35 208 -40 -35 210 -40 minecraft:terracotta
execute if score #zs room matches 1 run fill -27 204 -40 -22 204 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -31 205 -40 -31 208 -40 minecraft:terracotta
execute if score #zs room matches 1 run fill -31 206 -40 -30 209 -40 minecraft:sandstone
execute if score #zs room matches 1 run fill -35 209 -40 -35 209 -40 minecraft:terracotta
execute if score #zs room matches 1 run fill -28 205 -21 -28 208 -21 minecraft:terracotta
execute if score #zs room matches 1 run fill -36 209 -21 -36 210 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -39 202 -21 -39 204 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill -1 204 -35 -1 204 -33 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -1 207 -28 -1 208 -25 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -1 205 -32 -1 206 -29 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -1 206 -37 -1 208 -32 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -7 207 -40 -7 208 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -5 205 -40 -3 207 -40 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -16 203 -40 -14 205 -40 minecraft:sandstone
execute if score #zs room matches 1 run fill -14 210 -21 -11 210 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -11 206 -21 -9 207 -21 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -15 205 -21 -10 208 -21 minecraft:terracotta
execute if score #zs room matches 1 run fill -5 210 -21 -4 210 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill -12 207 -21 -10 210 -21 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 -39 -41 210 -22 minecraft:air
execute if score #zs room matches 1 run fill -40 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -40 210 -21 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -40 210 -39 -21 210 -22 minecraft:air
execute if score #zs room matches 1 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 1 run fill -52 201 -39 -52 201 -32 minecraft:red_sand
execute if score #zs room matches 1 run fill -26 201 -39 -25 201 -38 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 -39 -18 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -54 201 -38 -53 201 -38 minecraft:red_sand
execute if score #zs room matches 1 run fill -27 201 -38 -27 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -55 201 -37 -54 201 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill -26 201 -37 -26 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -55 201 -36 -55 201 -33 minecraft:red_sand
execute if score #zs room matches 1 run fill -56 201 -35 -56 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -35 -19 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 -35 -17 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -25 201 -34 -25 201 -30 minecraft:red_sand
execute if score #zs room matches 1 run fill -21 201 -34 -21 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -54 201 -33 -54 201 -32 minecraft:red_sand
execute if score #zs room matches 1 run fill -53 201 -32 -53 201 -32 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 -32 -50 201 -32 minecraft:red_sand
execute if score #zs room matches 1 run fill -24 201 -30 -24 201 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill -49 201 -29 -48 201 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill -23 201 -29 -23 201 -28 minecraft:red_sand
execute if score #zs room matches 1 run fill -47 201 -28 -47 201 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill -22 201 -28 -22 201 -28 minecraft:red_sand
execute if score #zs room matches 1 run fill -46 201 -27 -46 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -49 201 -26 -49 201 -24 minecraft:red_sand
execute if score #zs room matches 1 run fill -45 201 -26 -45 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -23 201 -26 -22 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -26 -17 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -24 201 -24 -24 201 -23 minecraft:red_sand
execute if score #zs room matches 1 run fill -52 201 -23 -50 201 -23 minecraft:red_sand
execute if score #zs room matches 1 run fill -52 201 -22 -52 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -24 201 -39 -19 201 -36 minecraft:sandstone
execute if score #zs room matches 1 run fill -24 202 -39 -19 202 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill -53 201 -37 -53 201 -33 minecraft:sandstone
execute if score #zs room matches 1 run fill -53 202 -37 -53 202 -33 minecraft:red_sand
execute if score #zs room matches 1 run fill -25 201 -37 -25 201 -35 minecraft:sandstone
execute if score #zs room matches 1 run fill -25 202 -37 -25 202 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -54 201 -36 -54 201 -34 minecraft:sandstone
execute if score #zs room matches 1 run fill -54 202 -36 -54 202 -34 minecraft:red_sand
execute if score #zs room matches 1 run fill -24 201 -35 -21 201 -35 minecraft:sandstone
execute if score #zs room matches 1 run fill -24 202 -35 -21 202 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -24 201 -34 -22 201 -34 minecraft:sandstone
execute if score #zs room matches 1 run fill -24 202 -34 -22 202 -34 minecraft:red_sand
execute if score #zs room matches 1 run fill -24 201 -33 -24 201 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill -24 202 -33 -24 202 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill -22 201 -33 -22 201 -29 minecraft:sandstone
execute if score #zs room matches 1 run fill -22 202 -33 -22 202 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill -23 201 -30 -23 201 -30 minecraft:sandstone
execute if score #zs room matches 1 run fill -23 202 -30 -23 202 -30 minecraft:red_sand
execute if score #zs room matches 1 run fill -48 201 -26 -48 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill -48 202 -26 -48 202 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -47 201 -25 -47 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill -47 202 -25 -47 202 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -49 201 -23 -49 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill -49 202 -23 -49 202 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 -22 -50 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill -51 202 -22 -50 202 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -23 201 -33 -23 202 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill -23 203 -33 -23 203 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 -35 -36 205 -35 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -36 206 -35 -36 206 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 -36 -37 205 -34 minecraft:terracotta
execute if score #zs room matches 1 run fill -37 206 -36 -37 206 -34 minecraft:red_sand
execute if score #zs room matches 1 run fill -38 201 -35 -38 205 -35 minecraft:terracotta
execute if score #zs room matches 1 run fill -38 206 -35 -38 206 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 -29 -36 206 -28 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -36 207 -29 -36 207 -28 minecraft:red_sand
execute if score #zs room matches 1 run fill -24 201 -22 -24 206 -22 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -24 207 -22 -24 207 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 -29 -37 206 -27 minecraft:terracotta
execute if score #zs room matches 1 run fill -37 207 -29 -37 207 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill -38 201 -28 -38 206 -27 minecraft:terracotta
execute if score #zs room matches 1 run fill -38 207 -28 -38 207 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill -26 201 -22 -25 206 -22 minecraft:terracotta
execute if score #zs room matches 1 run fill -26 207 -22 -25 207 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -46 201 -30 -44 207 -30 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -46 208 -30 -44 208 -30 minecraft:red_sand
execute if score #zs room matches 1 run fill -46 201 -29 -45 207 -29 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -46 208 -29 -45 208 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill -45 201 -31 -44 207 -31 minecraft:terracotta
execute if score #zs room matches 1 run fill -45 208 -31 -44 208 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 186 -30 -51 199 -25 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 186 -26 -54 199 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill -59 186 -29 -52 186 -26 minecraft:sandstone
execute if score #zs room matches 1 run fill -59 187 -29 -52 188 -26 minecraft:sand
execute if score #zs room matches 1 run fill -59 189 -29 -52 201 -26 minecraft:air
execute if score #zs room matches 1 run fill -59 186 -25 -55 186 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill -59 187 -25 -55 188 -22 minecraft:sand
execute if score #zs room matches 2 run fill -59 189 -25 -55 201 -22 minecraft:air
execute if score #zs room matches 3 positioned -16 201 -28 run function rlk:room/prop/sd_rock
execute if score #zs room matches 4 positioned -16 201 -37 run function rlk:room/prop/sd_pots
execute if score #zs room matches 5 positioned -9 201 -30 run function rlk:room/prop/sd_palm
execute if score #zs room matches 6 positioned -25 202 -31 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned -36 201 -25 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 7 positioned -51 201 -36 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 7 positioned -27 201 -25 run function rlk:room/prop/sd_pots
execute if score #zs room matches 7 positioned -42 201 -35 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned -35 201 -39 run function rlk:room/prop/sd_rock
execute if score #zs room matches 7 positioned -47 201 -39 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned -9 201 -36 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned -52 201 -25 run function rlk:room/prop/sd_pots
execute if score #zs room matches 7 positioned -12 201 -30 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 7 positioned -22 202 -26 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 7 positioned -40 201 -24 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -9 201 -35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -22 202 -23 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -47 202 -28 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -10 201 -28 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -14 201 -33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -59 201 -24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -59 201 -35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -36 201 -24 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -28 201 -25 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -23 204 -31 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -46 201 -33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -40 201 -35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -21 202 -34 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -34 201 -30 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -52 201 -29 run function rlk:room/prop/sd_bush
execute if score #zs room matches 7 positioned -33 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -39 201 -32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 positioned -48 201 -31 run function rlk:room/prop/sd_dry
execute if score #zs room matches 7 run setblock -46 209 -30 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -44 209 -31 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -37 207 -35 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -37 208 -29 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -37 208 -28 minecraft:dead_bush keep
execute if score #zs room matches 7 run setblock -36 207 -35 minecraft:dead_bush keep
return 8
