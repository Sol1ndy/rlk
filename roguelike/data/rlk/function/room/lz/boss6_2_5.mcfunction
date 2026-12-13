# 구역 건설 (boss6_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:red_sand
execute if score #zs room matches 2 run fill 0 201 -20 0 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 -1 19 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 -20 19 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -20 19 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:red_sand
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 20 201 -40 38 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 20 201 -39 38 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -39 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -20 39 200 -1 minecraft:red_sand
execute if score #zs room matches 4 run fill 39 201 -20 39 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 20 201 -1 38 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 20 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 3 200 -6 5 200 -3 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 20 200 -3 22 200 -2 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 31 200 -9 35 200 -7 minecraft:sand
execute if score #zs room matches 5 run fill 29 200 -22 33 200 -21 minecraft:sand
execute if score #zs room matches 5 run fill 18 200 -31 22 200 -28 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 11 200 -9 13 200 -6 minecraft:sandstone
execute if score #zs room matches 5 run fill 35 200 -20 37 200 -17 minecraft:sandstone
execute if score #zs room matches 5 run fill 10 200 -36 11 200 -35 minecraft:sand
execute if score #zs room matches 5 run fill 18 200 -24 19 200 -22 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 5 200 -28 6 200 -25 minecraft:sand
execute if score #zs room matches 5 run fill 32 200 -11 35 200 -9 minecraft:sand
execute if score #zs room matches 5 run fill 31 200 -31 34 200 -29 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 0 202 -35 0 205 -32 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 0 208 -29 0 210 -28 minecraft:sandstone
execute if score #zs room matches 5 run fill 0 204 -27 0 205 -26 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 0 204 -29 0 205 -24 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 0 209 -31 0 210 -29 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 0 206 -24 0 207 -22 minecraft:terracotta
execute if score #zs room matches 5 run fill 5 206 -40 8 207 -40 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 4 209 -40 9 210 -40 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 5 206 -40 7 207 -40 minecraft:terracotta
execute if score #zs room matches 5 run fill 10 201 -40 14 202 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 11 210 -40 16 210 -40 minecraft:terracotta
execute if score #zs room matches 5 run fill 0 202 -6 0 203 -1 minecraft:sandstone
execute if score #zs room matches 5 run fill 0 204 -18 0 204 -15 minecraft:terracotta
execute if score #zs room matches 5 run fill 0 206 -4 0 206 -2 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 3 209 -1 5 209 -1 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 9 201 -1 13 204 -1 minecraft:sandstone
execute if score #zs room matches 5 run fill 17 209 -1 18 209 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 11 208 -1 15 208 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 18 203 -1 18 205 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 39 207 -30 39 210 -30 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 39 201 -37 39 204 -35 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 39 204 -33 39 204 -28 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 28 207 -40 28 208 -40 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 24 209 -40 27 210 -40 minecraft:terracotta
execute if score #zs room matches 5 run fill 36 201 -40 38 203 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 30 206 -40 35 208 -40 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 39 210 -8 39 210 -7 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 39 201 -12 39 203 -11 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 39 203 -3 39 204 -2 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 39 207 -16 39 209 -12 minecraft:sandstone
execute if score #zs room matches 5 run fill 39 203 -17 39 204 -14 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 21 202 -1 22 204 -1 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 33 208 -1 38 208 -1 minecraft:terracotta
execute if score #zs room matches 5 run fill 31 206 -1 35 208 -1 minecraft:terracotta
execute if score #zs room matches 5 run fill 24 205 -1 27 206 -1 minecraft:sandstone
execute if score #zs room matches 5 run fill 33 209 -1 38 209 -1 minecraft:sandstone
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 19 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -1 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -20 19 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -39 38 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 5 positioned 24 201 -12 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 32 201 -38 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 32 201 -10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 24 201 -2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 21 201 -26 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 32 201 -12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 27 201 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 22 201 -32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 29 201 -22 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 28 201 -20 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 28 201 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 27 201 -30 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 29 201 -14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 20 201 -23 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 14 201 -33 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 30 201 -8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 30 201 -33 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 17 201 -20 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 33 201 -13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 20 201 -39 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 36 201 -33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 20 201 -22 run function rlk:room/prop/sd_dry
return 6
