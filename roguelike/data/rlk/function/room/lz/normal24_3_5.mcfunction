# 구역 건설 (normal24_3, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -41 -41 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -59 -41 208 -42 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -41 209 -42 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill -21 201 -60 -21 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 201 -60 -22 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -40 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -40 -22 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -40 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -34 200 -29 -33 200 -26 minecraft:sand
execute if score #zs room matches 1 run fill -45 200 -57 -41 200 -54 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -31 200 -59 -30 200 -56 minecraft:sand
execute if score #zs room matches 1 run fill -34 200 -29 -32 200 -28 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -37 200 -24 -35 200 -23 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -32 200 -47 -30 200 -46 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -32 200 -49 -29 200 -47 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -46 200 -48 -44 200 -45 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 207 -44 -60 210 -43 minecraft:terracotta
execute if score #zs room matches 1 run fill -60 207 -56 -60 209 -56 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -60 207 -43 -60 209 -43 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -57 201 -60 -55 204 -60 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -48 205 -60 -48 208 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -50 203 -60 -46 205 -60 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -57 202 -60 -54 205 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -46 210 -60 -41 210 -60 minecraft:sandstone
execute if score #zs room matches 1 run fill -54 204 -41 -49 205 -41 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 202 -42 -21 202 -42 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -21 201 -45 -21 201 -42 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -21 206 -53 -21 206 -53 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -21 201 -57 -21 201 -55 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -21 203 -51 -21 204 -50 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -38 201 -60 -38 203 -60 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -27 208 -60 -25 210 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -40 206 -23 -40 206 -23 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -40 201 -37 -40 202 -32 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -40 202 -37 -40 202 -36 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 209 -40 -40 209 -36 minecraft:terracotta
execute if score #zs room matches 1 run fill -21 204 -39 -21 207 -38 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -21 209 -28 -21 210 -23 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -21 206 -31 -21 206 -27 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -21 204 -38 -21 205 -36 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -21 204 -23 -21 207 -22 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -21 201 -27 -21 203 -24 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -29 207 -21 -29 208 -21 minecraft:terracotta
execute if score #zs room matches 1 run fill -32 203 -21 -30 204 -21 minecraft:sandstone
execute if score #zs room matches 1 run fill -25 201 -21 -23 202 -21 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 -41 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 -59 -41 210 -42 minecraft:air
execute if score #zs room matches 1 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -40 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -40 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 1 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -40 -22 210 -22 minecraft:air
execute if score #zs room matches 1 run fill -50 201 -59 -50 201 -50 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 -57 -59 201 -49 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 -47 -35 201 -46 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 -46 -37 201 -38 minecraft:red_sand
execute if score #zs room matches 1 run fill -38 201 -45 -38 201 -39 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 -45 -36 201 -45 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 -45 -28 201 -45 minecraft:red_sand
execute if score #zs room matches 1 run fill -29 201 -44 -28 201 -38 minecraft:red_sand
execute if score #zs room matches 1 run fill -27 201 -42 -27 201 -36 minecraft:red_sand
execute if score #zs room matches 1 run fill -26 201 -41 -26 201 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill -25 201 -40 -25 201 -38 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 -39 -36 201 -37 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 -39 -30 201 -38 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 -38 -31 201 -38 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 -45 -35 201 -39 minecraft:sandstone
execute if score #zs room matches 1 run fill -35 202 -45 -35 202 -39 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 -44 -36 201 -40 minecraft:sandstone
execute if score #zs room matches 1 run fill -36 202 -44 -36 202 -40 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 -44 -30 201 -40 minecraft:sandstone
execute if score #zs room matches 1 run fill -34 202 -44 -30 202 -40 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 -39 -31 201 -39 minecraft:sandstone
execute if score #zs room matches 1 run fill -34 202 -39 -31 202 -39 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 -54 -36 205 -53 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -37 206 -54 -36 206 -53 minecraft:red_sand
execute if score #zs room matches 1 run fill -57 186 -60 -52 199 -50 minecraft:sandstone
execute if score #zs room matches 1 run fill -48 186 -60 -42 199 -56 minecraft:sandstone
execute if score #zs room matches 1 run fill -48 186 -54 -42 199 -48 minecraft:sandstone
execute if score #zs room matches 1 run fill -57 186 -48 -52 199 -41 minecraft:sandstone
execute if score #zs room matches 1 run fill -48 186 -46 -42 199 -41 minecraft:sandstone
execute if score #zs room matches 1 run fill -34 186 -36 -29 199 -30 minecraft:sandstone
execute if score #zs room matches 1 run fill -56 186 -59 -53 186 -51 minecraft:sandstone
execute if score #zs room matches 1 run fill -56 187 -59 -53 188 -51 minecraft:sand
execute if score #zs room matches 1 run fill -56 189 -59 -53 201 -51 minecraft:air
execute if score #zs room matches 1 run fill -47 186 -59 -43 186 -57 minecraft:sandstone
execute if score #zs room matches 1 run fill -47 187 -59 -43 188 -57 minecraft:sand
execute if score #zs room matches 1 run fill -47 189 -59 -43 201 -57 minecraft:air
execute if score #zs room matches 1 run fill -47 186 -53 -43 186 -49 minecraft:sandstone
execute if score #zs room matches 1 run fill -47 187 -53 -43 188 -49 minecraft:sand
execute if score #zs room matches 1 run fill -47 189 -53 -43 201 -49 minecraft:air
execute if score #zs room matches 1 run fill -56 186 -47 -53 186 -42 minecraft:sandstone
execute if score #zs room matches 1 run fill -56 187 -47 -53 188 -42 minecraft:sand
execute if score #zs room matches 1 run fill -56 189 -47 -53 201 -42 minecraft:air
execute if score #zs room matches 1 run fill -47 186 -45 -43 186 -42 minecraft:sandstone
execute if score #zs room matches 1 run fill -47 187 -45 -43 188 -42 minecraft:sand
execute if score #zs room matches 1 run fill -47 189 -45 -43 201 -42 minecraft:air
execute if score #zs room matches 1 run fill -33 186 -35 -30 186 -31 minecraft:sandstone
execute if score #zs room matches 1 run fill -33 187 -35 -30 188 -31 minecraft:sand
execute if score #zs room matches 2 run fill -33 189 -35 -30 201 -31 minecraft:air
execute if score #zs room matches 3 positioned -42 201 -59 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 4 positioned -35 201 -56 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 5 positioned -34 201 -27 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned -49 201 -54 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 7 positioned -39 201 -24 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned -42 201 -56 run function rlk:room/prop/sd_rock
execute if score #zs room matches 9 positioned -24 201 -47 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 10 positioned -52 201 -55 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 10 positioned -25 201 -43 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 10 positioned -59 201 -46 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 10 positioned -29 201 -36 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 10 positioned -24 201 -40 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 10 positioned -23 201 -23 run function rlk:room/prop/sd_rock
execute if score #zs room matches 10 positioned -43 201 -49 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -57 201 -48 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -33 201 -24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -52 201 -52 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -42 201 -57 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -32 201 -30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -22 201 -33 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -49 201 -56 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -28 201 -56 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -41 201 -55 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -28 202 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -29 201 -32 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -32 201 -55 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -57 201 -46 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -28 201 -36 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -43 201 -45 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -34 201 -30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -37 201 -48 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 run setblock -37 207 -54 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -36 207 -54 minecraft:dead_bush keep
return 11
