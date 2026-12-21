# 구역 건설 (normal23_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -41 201 -40 -41 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -40 -42 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -21 -42 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -59 201 -39 -42 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -39 -42 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -48 200 -27 -47 200 -26 minecraft:sand
execute if score #zs room matches 2 run fill -45 200 -38 -43 200 -35 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -46 200 -38 -44 200 -36 minecraft:sand
execute if score #zs room matches 2 run fill -60 202 -26 -60 202 -22 minecraft:sandstone
execute if score #zs room matches 2 run fill -60 206 -29 -60 209 -24 minecraft:terracotta
execute if score #zs room matches 2 run fill -60 210 -28 -60 210 -23 minecraft:sandstone
execute if score #zs room matches 2 run fill -41 206 -34 -41 207 -33 minecraft:sandstone
execute if score #zs room matches 2 run fill -41 203 -22 -41 203 -21 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -41 207 -37 -41 208 -37 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -41 205 -34 -41 208 -30 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -41 202 -34 -41 203 -29 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -41 201 -25 -41 202 -21 minecraft:sandstone
execute if score #zs room matches 2 run fill -51 202 -40 -49 202 -40 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -57 204 -40 -56 205 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -52 207 -40 -52 209 -40 minecraft:sandstone
execute if score #zs room matches 2 run fill -49 210 -21 -45 210 -21 minecraft:sandstone
execute if score #zs room matches 2 run fill -48 205 -21 -46 208 -21 minecraft:terracotta
execute if score #zs room matches 2 run fill -51 207 -21 -47 208 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -40 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -40 -42 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -21 -42 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -39 -42 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -57 201 -39 -57 201 -35 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 -34 -55 201 -34 minecraft:red_sand
execute if score #zs room matches 2 run fill -55 201 -33 -55 201 -31 minecraft:red_sand
execute if score #zs room matches 2 run fill -57 201 -31 -56 201 -31 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 -30 -57 201 -30 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 -28 -55 201 -27 minecraft:red_sand
execute if score #zs room matches 2 run fill -55 201 -26 -55 201 -26 minecraft:red_sand
execute if score #zs room matches 2 run fill -54 201 -25 -50 201 -25 minecraft:red_sand
execute if score #zs room matches 2 run fill -51 201 -24 -50 201 -22 minecraft:red_sand
execute if score #zs room matches 2 run fill -58 201 -23 -57 201 -22 minecraft:red_sand
execute if score #zs room matches 2 run fill -58 201 -39 -58 201 -35 minecraft:sandstone
execute if score #zs room matches 2 run fill -58 202 -39 -58 202 -35 minecraft:red_sand
execute if score #zs room matches 2 run fill -57 201 -34 -57 201 -32 minecraft:sandstone
execute if score #zs room matches 2 run fill -57 202 -34 -57 202 -32 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 -33 -56 201 -32 minecraft:sandstone
execute if score #zs room matches 2 run fill -56 202 -33 -56 202 -32 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 -32 -58 201 -31 minecraft:sandstone
execute if score #zs room matches 2 run fill -59 202 -32 -58 202 -31 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 -26 -56 201 -22 minecraft:sandstone
execute if score #zs room matches 2 run fill -56 202 -26 -56 202 -22 minecraft:red_sand
execute if score #zs room matches 2 run fill -55 201 -25 -55 201 -22 minecraft:sandstone
execute if score #zs room matches 2 run fill -55 202 -25 -55 202 -22 minecraft:red_sand
execute if score #zs room matches 2 run fill -54 201 -24 -52 201 -22 minecraft:sandstone
execute if score #zs room matches 2 run fill -54 202 -24 -52 202 -22 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 -39 -59 202 -33 minecraft:sandstone
execute if score #zs room matches 2 run fill -59 203 -39 -59 203 -33 minecraft:red_sand
execute if score #zs room matches 2 run fill -58 201 -34 -58 202 -33 minecraft:sandstone
execute if score #zs room matches 2 run fill -58 203 -34 -58 203 -33 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 -29 -58 207 -24 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -59 208 -29 -58 208 -24 minecraft:red_sand
execute if score #zs room matches 2 run fill -57 201 -28 -57 207 -27 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -57 208 -28 -57 208 -27 minecraft:red_sand
execute if score #zs room matches 2 run fill -57 201 -29 -57 207 -29 minecraft:terracotta
execute if score #zs room matches 2 run fill -57 208 -29 -57 208 -29 minecraft:red_sand
execute if score #zs room matches 2 run fill -57 201 -26 -57 207 -24 minecraft:terracotta
execute if score #zs room matches 2 run fill -57 208 -26 -57 208 -24 minecraft:red_sand
execute if score #zs room matches 2 positioned -45 201 -22 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -51 202 -25 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned -57 203 -34 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -44 201 -36 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -51 202 -25 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -47 201 -35 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -53 201 -39 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -42 201 -36 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -46 201 -34 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -57 202 -22 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 run setblock -59 209 -29 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -58 209 -28 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -58 209 -25 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -58 209 -24 minecraft:dead_bush keep
return 3
