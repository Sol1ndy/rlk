# 구역 건설 (boss3_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 5 run fill 20 200 -35 24 200 -32 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 13 200 -23 14 200 -20 minecraft:sand
execute if score #zs room matches 5 run fill 29 200 -10 31 200 -7 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 7 200 -6 8 200 -5 minecraft:sand
execute if score #zs room matches 5 run fill 6 200 -8 8 200 -6 minecraft:sand
execute if score #zs room matches 5 run fill 0 201 -40 0 203 -35 minecraft:sandstone
execute if score #zs room matches 5 run fill 0 208 -37 0 209 -36 minecraft:sandstone
execute if score #zs room matches 5 run fill 0 209 -33 0 209 -29 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 0 208 -26 0 209 -21 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 0 202 -31 0 205 -27 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 0 210 -22 0 210 -22 minecraft:sandstone
execute if score #zs room matches 5 run fill 5 202 -40 8 203 -40 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 5 203 -40 8 204 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 5 205 -40 6 208 -40 minecraft:sandstone
execute if score #zs room matches 5 run fill 7 203 -40 12 203 -40 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 6 209 -40 7 209 -40 minecraft:sandstone
execute if score #zs room matches 5 run fill 0 210 -14 0 210 -14 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 0 210 -14 0 210 -13 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 0 204 -8 0 205 -4 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 0 207 -19 0 208 -14 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 0 210 -19 0 210 -18 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 4 202 -1 7 204 -1 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 9 207 -1 9 208 -1 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 4 203 -1 9 204 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 1 201 -1 6 204 -1 minecraft:sandstone
execute if score #zs room matches 5 run fill 39 207 -33 39 209 -30 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 39 208 -35 39 209 -30 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 39 203 -24 39 205 -24 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 36 205 -40 39 207 -40 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 28 202 -40 29 203 -40 minecraft:sandstone
execute if score #zs room matches 5 run fill 31 206 -40 36 207 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 26 203 -40 26 203 -40 minecraft:terracotta
execute if score #zs room matches 5 run fill 39 203 -15 39 204 -12 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 39 202 -14 39 204 -11 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 39 204 -13 39 207 -13 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 39 207 -18 39 207 -17 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 39 208 -11 39 209 -7 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 34 203 -1 34 203 -1 minecraft:terracotta
execute if score #zs room matches 5 run fill 21 209 -1 23 209 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 30 201 -1 32 202 -1 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 34 210 -1 35 210 -1 minecraft:cut_sandstone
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
execute if score #zs room matches 5 positioned 15 201 -35 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 20 201 -31 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 25 201 -17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 20 201 -27 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 1 201 -7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 17 201 -20 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 37 201 -25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 17 201 -32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 15 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 20 201 -33 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 15 201 -12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 6 201 -33 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 13 201 -30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 15 201 -8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 28 201 -35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 14 201 -36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 38 201 -30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 38 201 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 1 201 -17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 33 201 -20 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 38 201 -38 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 32 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 5 201 -37 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 8 201 -13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 37 201 -8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 19 201 -21 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 31 201 -35 run function rlk:room/prop/sd_dry
return 6
