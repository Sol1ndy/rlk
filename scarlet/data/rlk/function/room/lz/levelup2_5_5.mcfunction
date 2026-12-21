# 구역 건설 (levelup2_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -41 201 -40 -41 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -40 -42 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -21 -42 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -59 201 -39 -42 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -39 -42 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -45 200 -32 -43 200 -31 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -46 200 -30 -42 200 -29 minecraft:sand
execute if score #zs room matches 2 run fill -60 201 -34 -60 201 -31 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -60 210 -37 -60 210 -37 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -60 203 -37 -60 204 -37 minecraft:sandstone
execute if score #zs room matches 2 run fill -60 209 -28 -60 210 -23 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -41 201 -30 -41 203 -25 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -41 206 -39 -41 206 -34 minecraft:terracotta
execute if score #zs room matches 2 run fill -41 208 -23 -41 208 -23 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -55 201 -40 -52 201 -40 minecraft:terracotta
execute if score #zs room matches 2 run fill -59 206 -21 -56 207 -21 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -52 207 -21 -48 208 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -54 206 -21 -54 208 -21 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -40 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -40 -42 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -21 -42 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -39 -42 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 201 -35 -56 201 -35 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 -34 -55 201 -34 minecraft:red_sand
execute if score #zs room matches 2 run fill -55 201 -33 -55 201 -27 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 -27 -56 201 -27 minecraft:red_sand
execute if score #zs room matches 2 run fill -57 201 -26 -57 201 -23 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 -23 -58 201 -23 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 -34 -57 201 -33 minecraft:sandstone
execute if score #zs room matches 2 run fill -59 202 -34 -57 202 -33 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 -33 -56 201 -28 minecraft:sandstone
execute if score #zs room matches 2 run fill -56 202 -33 -56 202 -28 minecraft:red_sand
execute if score #zs room matches 2 run fill -57 201 -27 -57 201 -27 minecraft:sandstone
execute if score #zs room matches 2 run fill -57 202 -27 -57 202 -27 minecraft:red_sand
execute if score #zs room matches 2 run fill -58 201 -26 -58 201 -24 minecraft:sandstone
execute if score #zs room matches 2 run fill -58 202 -26 -58 202 -24 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 -25 -59 201 -24 minecraft:sandstone
execute if score #zs room matches 2 run fill -59 202 -25 -59 202 -24 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 -32 -57 202 -28 minecraft:sandstone
execute if score #zs room matches 2 run fill -59 203 -32 -57 203 -28 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 -27 -58 202 -27 minecraft:sandstone
execute if score #zs room matches 2 run fill -59 203 -27 -58 203 -27 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 -26 -59 202 -26 minecraft:sandstone
execute if score #zs room matches 2 run fill -59 203 -26 -59 203 -26 minecraft:red_sand
execute if score #zs room matches 2 run fill -54 201 -39 -52 205 -38 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -54 206 -39 -52 206 -38 minecraft:red_sand
execute if score #zs room matches 2 run fill -51 201 -39 -50 205 -38 minecraft:terracotta
execute if score #zs room matches 2 run fill -51 206 -39 -50 206 -38 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 -36 -55 207 -36 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -56 208 -36 -55 208 -36 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 -37 -55 207 -37 minecraft:terracotta
execute if score #zs room matches 2 run fill -56 208 -37 -55 208 -37 minecraft:red_sand
execute if score #zs room matches 2 positioned -51 201 -35 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned -56 203 -33 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -48 201 -36 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -57 201 -38 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -59 204 -26 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -58 204 -31 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -47 201 -31 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -48 201 -31 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -45 201 -39 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 run setblock -56 209 -36 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -55 209 -37 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -53 207 -39 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -53 207 -38 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -52 207 -39 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -52 207 -38 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -50 207 -39 minecraft:dead_bush keep
return 3
