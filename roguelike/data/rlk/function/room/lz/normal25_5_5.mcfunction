# 구역 건설 (normal25_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -41 201 -60 -41 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -60 -42 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -59 -42 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -42 209 -41 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -41 201 -40 -41 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -40 -42 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -40 -42 209 -21 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -1 -42 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -20 -42 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -20 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -59 200 -39 -58 200 -37 minecraft:sandstone
execute if score #zs room matches 1 run fill -59 200 -3 -55 200 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill -52 200 -35 -51 200 -32 minecraft:sandstone
execute if score #zs room matches 1 run fill -46 200 -10 -42 200 -9 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -52 200 -37 -51 200 -34 minecraft:sand
execute if score #zs room matches 1 run fill -43 200 -11 -42 200 -10 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -60 203 -48 -60 205 -48 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -60 208 -57 -60 209 -54 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 201 -56 -60 201 -55 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -60 207 -46 -60 207 -45 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -60 201 -57 -60 202 -55 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -60 210 -45 -60 210 -45 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -41 209 -60 -41 210 -57 minecraft:sandstone
execute if score #zs room matches 1 run fill -58 208 -60 -54 210 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -60 209 -60 -58 210 -60 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -59 208 -60 -55 208 -60 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -60 204 -34 -60 204 -30 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -60 204 -31 -60 207 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill -41 203 -36 -41 206 -35 minecraft:sandstone
execute if score #zs room matches 1 run fill -41 210 -27 -41 210 -25 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -60 202 -17 -60 202 -15 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -60 204 -17 -60 207 -13 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -60 203 -6 -60 203 -6 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -60 207 -17 -60 210 -12 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -60 206 -19 -60 209 -16 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -41 209 -6 -41 210 -6 minecraft:terracotta
execute if score #zs room matches 1 run fill -41 209 -12 -41 209 -8 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -41 209 -17 -41 210 -13 minecraft:terracotta
execute if score #zs room matches 1 run fill -41 204 -12 -41 205 -7 minecraft:sandstone
execute if score #zs room matches 1 run fill -47 204 -1 -46 204 -1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -45 201 -1 -43 204 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -41 210 -60 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 -60 -42 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 -59 -42 210 -41 minecraft:air
execute if score #zs room matches 1 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -41 210 -40 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 -40 -42 210 -21 minecraft:air
execute if score #zs room matches 1 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 -20 -42 210 -2 minecraft:air
execute if score #zs room matches 1 run fill -51 201 -53 -49 201 -52 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 -51 -51 201 -40 minecraft:red_sand
execute if score #zs room matches 1 run fill -49 201 -51 -49 201 -48 minecraft:red_sand
execute if score #zs room matches 1 run fill -48 201 -47 -45 201 -47 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -46 -50 201 -46 minecraft:red_sand
execute if score #zs room matches 1 run fill -47 201 -46 -45 201 -46 minecraft:red_sand
execute if score #zs room matches 1 run fill -45 201 -45 -44 201 -43 minecraft:red_sand
execute if score #zs room matches 1 run fill -48 201 -43 -46 201 -43 minecraft:red_sand
execute if score #zs room matches 1 run fill -49 201 -42 -49 201 -39 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -40 -50 201 -39 minecraft:red_sand
execute if score #zs room matches 1 run fill -56 201 -27 -55 201 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 -25 -56 201 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill -54 201 -25 -46 201 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 -24 -58 201 -23 minecraft:red_sand
execute if score #zs room matches 1 run fill -45 201 -24 -45 201 -20 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 -22 -59 201 -17 minecraft:red_sand
execute if score #zs room matches 1 run fill -55 201 -20 -53 201 -20 minecraft:red_sand
execute if score #zs room matches 1 run fill -58 201 -19 -58 201 -16 minecraft:red_sand
execute if score #zs room matches 1 run fill -46 201 -19 -46 201 -19 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -18 -47 201 -18 minecraft:red_sand
execute if score #zs room matches 1 run fill -57 201 -17 -57 201 -16 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -17 -49 201 -17 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -16 -50 201 -16 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 -14 -57 201 -13 minecraft:red_sand
execute if score #zs room matches 1 run fill -56 201 -12 -55 201 -12 minecraft:red_sand
execute if score #zs room matches 1 run fill -55 201 -11 -54 201 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill -49 201 -11 -47 201 -10 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -10 -50 201 -8 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 -9 -51 201 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -47 201 -9 -47 201 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -56 201 -6 -55 201 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -6 -50 201 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill -49 201 -4 -48 201 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill -46 201 -4 -44 201 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill -47 201 -3 -45 201 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -51 -50 201 -47 minecraft:sandstone
execute if score #zs room matches 1 run fill -50 202 -51 -50 202 -47 minecraft:red_sand
execute if score #zs room matches 1 run fill -49 201 -47 -49 201 -43 minecraft:sandstone
execute if score #zs room matches 1 run fill -49 202 -47 -49 202 -43 minecraft:red_sand
execute if score #zs room matches 1 run fill -48 201 -46 -48 201 -46 minecraft:sandstone
execute if score #zs room matches 1 run fill -48 202 -46 -48 202 -46 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -45 -50 201 -41 minecraft:sandstone
execute if score #zs room matches 1 run fill -50 202 -45 -50 202 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill -46 201 -45 -46 201 -44 minecraft:sandstone
execute if score #zs room matches 1 run fill -46 202 -45 -46 202 -44 minecraft:red_sand
execute if score #zs room matches 1 run fill -55 201 -25 -55 201 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill -55 202 -25 -55 202 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -57 201 -24 -56 201 -18 minecraft:sandstone
execute if score #zs room matches 1 run fill -57 202 -24 -56 202 -18 minecraft:red_sand
execute if score #zs room matches 1 run fill -54 201 -24 -46 201 -24 minecraft:sandstone
execute if score #zs room matches 1 run fill -54 202 -24 -46 202 -24 minecraft:red_sand
execute if score #zs room matches 1 run fill -54 201 -23 -52 201 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill -54 202 -23 -52 202 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -46 201 -23 -46 201 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill -46 202 -23 -46 202 -20 minecraft:red_sand
execute if score #zs room matches 1 run fill -58 201 -22 -58 201 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill -58 202 -22 -58 202 -20 minecraft:red_sand
execute if score #zs room matches 1 run fill -52 201 -20 -51 201 -18 minecraft:sandstone
execute if score #zs room matches 1 run fill -52 202 -20 -51 202 -18 minecraft:red_sand
execute if score #zs room matches 1 run fill -47 201 -20 -47 201 -19 minecraft:sandstone
execute if score #zs room matches 1 run fill -47 202 -20 -47 202 -19 minecraft:red_sand
execute if score #zs room matches 1 run fill -55 201 -19 -53 201 -19 minecraft:sandstone
execute if score #zs room matches 1 run fill -55 202 -19 -53 202 -19 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -19 -48 201 -19 minecraft:sandstone
execute if score #zs room matches 1 run fill -50 202 -19 -48 202 -19 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 -12 -57 201 -10 minecraft:sandstone
execute if score #zs room matches 1 run fill -59 202 -12 -57 202 -10 minecraft:red_sand
execute if score #zs room matches 1 run fill -56 201 -11 -56 201 -7 minecraft:sandstone
execute if score #zs room matches 1 run fill -56 202 -11 -56 202 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill -49 201 -9 -48 201 -5 minecraft:sandstone
execute if score #zs room matches 1 run fill -49 202 -9 -48 202 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -7 -50 201 -7 minecraft:sandstone
execute if score #zs room matches 1 run fill -50 202 -7 -50 202 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill -47 201 -4 -47 201 -4 minecraft:sandstone
execute if score #zs room matches 1 run fill -47 202 -4 -47 202 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 -23 -47 202 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill -51 203 -23 -47 203 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -20 -48 202 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill -50 203 -20 -48 203 -20 minecraft:red_sand
execute if score #zs room matches 1 run fill -55 201 -18 -53 202 -18 minecraft:sandstone
execute if score #zs room matches 1 run fill -55 203 -18 -53 203 -18 minecraft:red_sand
execute if score #zs room matches 1 run fill -56 201 -16 -52 203 -13 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -56 204 -16 -52 204 -13 minecraft:red_sand
execute if score #zs room matches 1 run fill -56 201 -17 -51 203 -17 minecraft:terracotta
execute if score #zs room matches 1 run fill -56 204 -17 -51 204 -17 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 -16 -51 203 -13 minecraft:terracotta
execute if score #zs room matches 1 run fill -51 204 -16 -51 204 -13 minecraft:red_sand
execute if score #zs room matches 1 run fill -48 201 -45 -47 207 -44 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -48 208 -45 -47 208 -44 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 -29 -58 207 -26 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -59 208 -29 -58 208 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill -57 201 -28 -57 207 -27 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -57 208 -28 -57 208 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 -9 -58 207 -9 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -59 208 -9 -58 208 -9 minecraft:red_sand
execute if score #zs room matches 1 run fill -57 201 -8 -57 207 -4 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -57 208 -8 -57 208 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 -6 -58 207 -4 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -59 208 -6 -58 208 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill -57 201 -29 -57 207 -29 minecraft:terracotta
execute if score #zs room matches 1 run fill -57 208 -29 -57 208 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill -57 201 -26 -57 207 -26 minecraft:terracotta
execute if score #zs room matches 1 run fill -57 208 -26 -57 208 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill -57 201 -9 -57 207 -9 minecraft:terracotta
execute if score #zs room matches 1 run fill -57 208 -9 -57 208 -9 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 -8 -58 207 -7 minecraft:terracotta
execute if score #zs room matches 1 run fill -59 208 -8 -58 208 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill -57 186 -60 -53 199 -50 minecraft:sandstone
execute if score #zs room matches 1 run fill -57 186 -48 -53 199 -40 minecraft:sandstone
execute if score #zs room matches 1 run fill -47 186 -41 -41 199 -35 minecraft:sandstone
execute if score #zs room matches 1 run fill -56 186 -59 -54 186 -51 minecraft:sandstone
execute if score #zs room matches 1 run fill -56 187 -59 -54 188 -51 minecraft:sand
execute if score #zs room matches 1 run fill -56 189 -59 -54 201 -51 minecraft:air
execute if score #zs room matches 1 run fill -56 186 -47 -54 186 -41 minecraft:sandstone
execute if score #zs room matches 1 run fill -56 187 -47 -54 188 -41 minecraft:sand
execute if score #zs room matches 1 run fill -56 189 -47 -54 201 -41 minecraft:air
execute if score #zs room matches 1 run fill -46 186 -40 -42 186 -36 minecraft:sandstone
execute if score #zs room matches 1 run fill -46 187 -40 -42 188 -36 minecraft:sand
execute if score #zs room matches 2 run fill -46 189 -40 -42 201 -36 minecraft:air
execute if score #zs room matches 3 positioned -48 201 -13 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 4 positioned -53 201 -57 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 5 positioned -48 201 -50 run function rlk:room/prop/sd_rock
execute if score #zs room matches 6 positioned -43 201 -52 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned -53 201 -2 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned -43 201 -24 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned -50 202 -53 run function rlk:room/prop/sd_rock
execute if score #zs room matches 8 positioned -46 201 -17 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned -45 201 -30 run function rlk:room/prop/sd_palm
execute if score #zs room matches 8 positioned -45 201 -51 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -54 201 -40 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -46 201 -8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -42 201 -19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -43 201 -40 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -56 205 -15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -59 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -46 201 -13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -53 201 -44 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -43 201 -27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -46 201 -37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -46 203 -44 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -51 202 -43 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -46 201 -6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -44 201 -42 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -42 201 -46 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -56 201 -52 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -51 202 -41 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 run setblock -59 209 -26 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -59 209 -8 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -59 209 -5 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -59 209 -4 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -58 209 -8 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -58 209 -6 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -57 209 -29 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -57 209 -9 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -57 209 -8 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -57 209 -5 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -48 209 -44 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -47 209 -45 minecraft:dead_bush keep
return 9
