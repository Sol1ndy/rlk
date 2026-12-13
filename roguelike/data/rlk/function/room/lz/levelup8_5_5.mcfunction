# 구역 건설 (levelup8_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -59 -41 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -41 209 -41 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -21 -41 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -40 -41 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -40 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill -21 201 -60 -21 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 201 -60 -22 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -40 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 201 -21 -22 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 201 -40 -22 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -40 209 -40 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -49 200 -25 -47 200 -24 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -56 200 -55 -52 200 -53 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -46 200 -29 -43 200 -27 minecraft:sand
execute if score #zs room matches 1 run fill -60 208 -59 -60 209 -54 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -60 201 -46 -60 204 -41 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -60 208 -59 -60 210 -57 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -43 204 -60 -43 206 -60 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -46 207 -60 -41 207 -60 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -51 203 -60 -46 204 -60 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -59 210 -60 -56 210 -60 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -60 203 -32 -60 205 -31 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -60 203 -29 -60 203 -26 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -60 204 -27 -60 206 -24 minecraft:terracotta
execute if score #zs room matches 1 run fill -60 208 -38 -60 210 -34 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -42 205 -21 -41 207 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill -50 209 -21 -50 210 -21 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -50 209 -21 -49 210 -21 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -60 201 -21 -57 203 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 201 -53 -21 204 -50 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -21 208 -57 -21 210 -53 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 210 -57 -21 210 -53 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -31 205 -60 -27 206 -60 minecraft:sandstone
execute if score #zs room matches 1 run fill -33 205 -60 -32 208 -60 minecraft:sandstone
execute if score #zs room matches 1 run fill -39 207 -60 -36 208 -60 minecraft:sandstone
execute if score #zs room matches 1 run fill -31 207 -60 -29 208 -60 minecraft:terracotta
execute if score #zs room matches 1 run fill -27 207 -60 -23 208 -60 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -21 209 -39 -21 209 -35 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 201 -33 -21 201 -32 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 201 -35 -21 202 -35 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -21 209 -29 -21 210 -25 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -36 209 -21 -32 210 -21 minecraft:terracotta
execute if score #zs room matches 1 run fill -22 206 -21 -21 206 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -40 209 -21 -39 210 -21 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -31 204 -21 -26 206 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 -59 -41 210 -41 minecraft:air
execute if score #zs room matches 1 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 -40 -41 210 -22 minecraft:air
execute if score #zs room matches 1 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -40 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -40 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 1 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -40 210 -40 -22 210 -22 minecraft:air
execute if score #zs room matches 1 run fill -51 201 -59 -51 201 -52 minecraft:red_sand
execute if score #zs room matches 1 run fill -46 201 -59 -46 201 -58 minecraft:red_sand
execute if score #zs room matches 1 run fill -45 201 -58 -45 201 -56 minecraft:red_sand
execute if score #zs room matches 1 run fill -46 201 -56 -46 201 -54 minecraft:red_sand
execute if score #zs room matches 1 run fill -27 201 -55 -27 201 -49 minecraft:red_sand
execute if score #zs room matches 1 run fill -24 201 -55 -23 201 -49 minecraft:red_sand
execute if score #zs room matches 1 run fill -47 201 -54 -47 201 -53 minecraft:red_sand
execute if score #zs room matches 1 run fill -28 201 -54 -28 201 -50 minecraft:red_sand
execute if score #zs room matches 1 run fill -22 201 -54 -22 201 -50 minecraft:red_sand
execute if score #zs room matches 1 run fill -49 201 -53 -48 201 -53 minecraft:red_sand
execute if score #zs room matches 1 run fill -26 201 -53 -25 201 -49 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -52 -49 201 -52 minecraft:red_sand
execute if score #zs room matches 1 run fill -57 201 -46 -55 201 -38 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 -45 -58 201 -39 minecraft:red_sand
execute if score #zs room matches 1 run fill -54 201 -45 -53 201 -39 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -45 -48 201 -44 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 -44 -51 201 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill -47 201 -44 -45 201 -44 minecraft:red_sand
execute if score #zs room matches 1 run fill -52 201 -43 -52 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -43 -49 201 -43 minecraft:red_sand
execute if score #zs room matches 1 run fill -45 201 -43 -45 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 -41 -31 201 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 -40 -35 201 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill -53 201 -38 -53 201 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 -37 -51 201 -34 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 -36 -32 201 -33 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -35 -46 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -44 201 -35 -42 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 -35 -36 201 -35 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -34 -49 201 -33 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 -33 -36 201 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 -32 -37 201 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 -32 -32 201 -25 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 -31 -55 201 -30 minecraft:red_sand
execute if score #zs room matches 1 run fill -38 201 -31 -38 201 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 -31 -34 201 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill -54 201 -30 -53 201 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 -30 -33 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -55 201 -29 -55 201 -29 minecraft:red_sand
execute if score #zs room matches 1 run fill -52 201 -29 -52 201 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill -53 201 -28 -53 201 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill -56 201 -27 -54 201 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 -27 -51 201 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill -57 201 -26 -57 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -31 201 -24 -31 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 -23 -32 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 -22 -34 201 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -59 -50 201 -58 minecraft:sandstone
execute if score #zs room matches 1 run fill -50 202 -59 -50 202 -58 minecraft:red_sand
execute if score #zs room matches 1 run fill -48 201 -59 -47 201 -59 minecraft:sandstone
execute if score #zs room matches 1 run fill -48 202 -59 -47 202 -59 minecraft:red_sand
execute if score #zs room matches 1 run fill -47 201 -58 -47 201 -55 minecraft:sandstone
execute if score #zs room matches 1 run fill -47 202 -58 -47 202 -55 minecraft:red_sand
execute if score #zs room matches 1 run fill -46 201 -57 -46 201 -57 minecraft:sandstone
execute if score #zs room matches 1 run fill -46 202 -57 -46 202 -57 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -55 -50 201 -53 minecraft:sandstone
execute if score #zs room matches 1 run fill -50 202 -55 -50 202 -53 minecraft:red_sand
execute if score #zs room matches 1 run fill -48 201 -55 -48 201 -54 minecraft:sandstone
execute if score #zs room matches 1 run fill -48 202 -55 -48 202 -54 minecraft:red_sand
execute if score #zs room matches 1 run fill -49 201 -54 -49 201 -54 minecraft:sandstone
execute if score #zs room matches 1 run fill -49 202 -54 -49 202 -54 minecraft:red_sand
execute if score #zs room matches 1 run fill -48 201 -43 -46 201 -36 minecraft:sandstone
execute if score #zs room matches 1 run fill -48 202 -43 -46 202 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -42 -49 201 -36 minecraft:sandstone
execute if score #zs room matches 1 run fill -50 202 -42 -49 202 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 -40 -51 201 -38 minecraft:sandstone
execute if score #zs room matches 1 run fill -51 202 -40 -51 202 -38 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 -32 -33 201 -32 minecraft:sandstone
execute if score #zs room matches 1 run fill -34 202 -32 -33 202 -32 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 -31 -33 201 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill -33 202 -31 -33 202 -31 minecraft:red_sand
execute if score #zs room matches 1 run fill -58 201 -29 -56 201 -28 minecraft:sandstone
execute if score #zs room matches 1 run fill -58 202 -29 -56 202 -28 minecraft:red_sand
execute if score #zs room matches 1 run fill -55 201 -28 -54 201 -28 minecraft:sandstone
execute if score #zs room matches 1 run fill -55 202 -28 -54 202 -28 minecraft:red_sand
execute if score #zs room matches 1 run fill -58 201 -27 -57 201 -27 minecraft:sandstone
execute if score #zs room matches 1 run fill -58 202 -27 -57 202 -27 minecraft:red_sand
execute if score #zs room matches 1 run fill -58 201 -26 -58 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill -58 202 -26 -58 202 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 -25 -59 201 -22 minecraft:sandstone
execute if score #zs room matches 1 run fill -59 202 -25 -59 202 -22 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 -24 -32 201 -24 minecraft:sandstone
execute if score #zs room matches 1 run fill -32 202 -24 -32 202 -24 minecraft:red_sand
execute if score #zs room matches 1 run fill -49 201 -59 -49 202 -58 minecraft:sandstone
execute if score #zs room matches 1 run fill -49 203 -59 -49 203 -58 minecraft:red_sand
execute if score #zs room matches 1 run fill -48 201 -58 -48 202 -56 minecraft:sandstone
execute if score #zs room matches 1 run fill -48 203 -58 -48 203 -56 minecraft:red_sand
execute if score #zs room matches 1 run fill -49 201 -55 -49 202 -55 minecraft:sandstone
execute if score #zs room matches 1 run fill -49 203 -55 -49 203 -55 minecraft:red_sand
execute if score #zs room matches 1 run fill -52 201 -47 -51 205 -47 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -52 206 -47 -51 206 -47 minecraft:red_sand
execute if score #zs room matches 1 run fill -52 201 -46 -52 205 -46 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -52 206 -46 -52 206 -46 minecraft:red_sand
execute if score #zs room matches 1 run fill -53 201 -33 -52 205 -32 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -53 206 -33 -52 206 -32 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 -46 -51 205 -46 minecraft:terracotta
execute if score #zs room matches 1 run fill -51 206 -46 -51 206 -46 minecraft:red_sand
execute if score #zs room matches 1 run fill -50 201 -57 -49 207 -56 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -50 208 -57 -49 208 -56 minecraft:red_sand
execute if score #zs room matches 1 run fill -26 201 -55 -25 207 -54 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -26 208 -55 -25 208 -54 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 -29 -59 207 -26 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -59 208 -29 -59 208 -26 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 -52 -31 207 -51 minecraft:terracotta
execute if score #zs room matches 1 run fill -32 208 -52 -31 208 -51 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 186 -60 -53 199 -51 minecraft:sandstone
execute if score #zs room matches 1 run fill -47 186 -33 -42 199 -27 minecraft:sandstone
execute if score #zs room matches 1 run fill -59 186 -59 -54 186 -52 minecraft:sandstone
execute if score #zs room matches 1 run fill -59 187 -59 -54 188 -52 minecraft:sand
execute if score #zs room matches 1 run fill -59 189 -59 -54 201 -52 minecraft:air
execute if score #zs room matches 1 run fill -46 186 -32 -43 186 -28 minecraft:sandstone
execute if score #zs room matches 1 run fill -46 187 -32 -43 188 -28 minecraft:sand
execute if score #zs room matches 2 run fill -46 189 -32 -43 201 -28 minecraft:air
execute if score #zs room matches 3 positioned -47 201 -45 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 4 positioned -41 201 -34 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 5 positioned -40 201 -56 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned -38 201 -54 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned -40 201 -53 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 8 positioned -43 201 -48 run function rlk:room/prop/sd_palm
execute if score #zs room matches 8 positioned -41 201 -27 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned -56 201 -49 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned -23 201 -46 run function rlk:room/prop/sd_rock
execute if score #zs room matches 8 positioned -47 203 -42 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 8 positioned -35 202 -36 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 8 positioned -57 201 -33 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned -45 201 -54 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 8 positioned -33 201 -47 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 8 positioned -29 201 -59 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned -50 201 -50 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 8 positioned -25 201 -44 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -47 201 -34 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -29 201 -39 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -47 203 -41 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -42 201 -34 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -34 201 -56 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -40 201 -26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -57 202 -26 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -56 201 -51 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -52 201 -56 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -53 202 -29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -35 201 -30 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -41 201 -37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -26 201 -41 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -32 202 -31 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -51 202 -57 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -51 201 -32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -31 202 -40 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -45 201 -54 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -38 201 -25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -33 202 -41 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -58 203 -23 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -28 202 -53 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned -45 201 -31 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned -37 201 -52 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 run setblock -59 209 -29 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -59 209 -26 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -52 207 -47 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -52 207 -32 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -51 207 -47 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -49 209 -56 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock -25 209 -55 minecraft:dead_bush keep
return 9
