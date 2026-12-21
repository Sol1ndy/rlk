# 구역 건설 (levelup10_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:red_sand
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 19 201 0 19 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 1 201 19 18 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 13 200 -13 16 200 -11 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 10 200 1 12 200 4 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 4 200 10 8 200 12 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 2 200 -9 4 200 -7 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 0 209 -14 0 209 -14 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 0 203 -15 0 205 -14 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 0 202 -7 0 202 -4 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 0 209 -18 0 210 -14 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 0 201 -16 0 201 -13 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 0 203 -6 0 206 -3 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 19 203 -19 19 204 -19 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 19 209 -11 19 209 -9 minecraft:terracotta
execute if score #zs room matches 4 run fill 19 203 -9 19 206 -6 minecraft:sandstone
execute if score #zs room matches 4 run fill 19 210 -8 19 210 -5 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 19 207 -10 19 207 -7 minecraft:sandstone
execute if score #zs room matches 4 run fill 19 203 -20 19 205 -19 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 7 203 -20 11 206 -20 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill 14 206 -20 19 206 -20 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 5 209 -20 8 210 -20 minecraft:sandstone
execute if score #zs room matches 4 run fill 10 209 -20 11 209 -20 minecraft:sandstone
execute if score #zs room matches 4 run fill 13 203 -20 14 205 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 14 206 -20 14 209 -20 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 0 208 9 0 208 12 minecraft:sandstone
execute if score #zs room matches 4 run fill 0 202 13 0 202 16 minecraft:terracotta
execute if score #zs room matches 4 run fill 0 201 18 0 202 19 minecraft:sandstone
execute if score #zs room matches 4 run fill 19 204 13 19 205 17 minecraft:terracotta
execute if score #zs room matches 4 run fill 19 210 13 19 210 17 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 19 209 15 19 209 19 minecraft:sandstone
execute if score #zs room matches 4 run fill 8 210 19 13 210 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 11 208 19 14 209 19 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 9 207 19 14 210 19 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 1 207 19 1 209 19 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 5 208 19 10 208 19 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill 14 201 -8 18 201 -7 minecraft:red_sand
execute if score #zs room matches 4 run fill 10 201 -6 13 201 -5 minecraft:red_sand
execute if score #zs room matches 4 run fill 18 201 -6 18 201 -6 minecraft:red_sand
execute if score #zs room matches 4 run fill 9 201 -5 9 201 -5 minecraft:red_sand
execute if score #zs room matches 4 run fill 14 201 -5 14 201 -5 minecraft:red_sand
execute if score #zs room matches 4 run fill 15 201 -4 15 201 4 minecraft:red_sand
execute if score #zs room matches 4 run fill 18 201 2 18 201 4 minecraft:red_sand
execute if score #zs room matches 4 run fill 16 201 3 17 201 4 minecraft:red_sand
execute if score #zs room matches 4 run fill 16 201 10 16 201 12 minecraft:red_sand
execute if score #zs room matches 4 run fill 14 201 11 15 201 12 minecraft:red_sand
execute if score #zs room matches 4 run fill 17 201 11 17 201 12 minecraft:red_sand
execute if score #zs room matches 4 run fill 18 201 12 18 201 12 minecraft:red_sand
execute if score #zs room matches 4 run fill 14 201 13 14 201 13 minecraft:red_sand
execute if score #zs room matches 4 run fill 11 201 14 13 201 14 minecraft:red_sand
execute if score #zs room matches 4 run fill 11 201 15 12 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill 10 201 16 10 201 16 minecraft:red_sand
execute if score #zs room matches 4 run fill 14 201 -6 17 201 -6 minecraft:sandstone
execute if score #zs room matches 4 run fill 14 202 -6 17 202 -6 minecraft:red_sand
execute if score #zs room matches 4 run fill 15 201 -5 18 201 -5 minecraft:sandstone
execute if score #zs room matches 4 run fill 15 202 -5 18 202 -5 minecraft:red_sand
execute if score #zs room matches 4 run fill 16 201 -4 16 201 2 minecraft:sandstone
execute if score #zs room matches 4 run fill 16 202 -4 16 202 2 minecraft:red_sand
execute if score #zs room matches 4 run fill 17 201 -1 18 201 1 minecraft:sandstone
execute if score #zs room matches 4 run fill 17 202 -1 18 202 1 minecraft:red_sand
execute if score #zs room matches 4 run fill 17 201 2 17 201 2 minecraft:sandstone
execute if score #zs room matches 4 run fill 17 202 2 17 202 2 minecraft:red_sand
execute if score #zs room matches 4 run fill 15 201 13 18 201 18 minecraft:sandstone
execute if score #zs room matches 4 run fill 15 202 13 18 202 18 minecraft:red_sand
execute if score #zs room matches 4 run fill 14 201 14 14 201 18 minecraft:sandstone
execute if score #zs room matches 4 run fill 14 202 14 14 202 18 minecraft:red_sand
execute if score #zs room matches 4 run fill 13 201 15 13 201 18 minecraft:sandstone
execute if score #zs room matches 4 run fill 13 202 15 13 202 18 minecraft:red_sand
execute if score #zs room matches 4 run fill 3 201 6 4 206 7 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 3 207 6 4 207 7 minecraft:red_sand
execute if score #zs room matches 4 run fill 18 201 9 18 207 9 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 18 208 9 18 208 9 minecraft:red_sand
execute if score #zs room matches 4 run fill 17 201 -4 18 207 -2 minecraft:terracotta
execute if score #zs room matches 4 run fill 17 208 -4 18 208 -2 minecraft:red_sand
execute if score #zs room matches 4 run fill 18 201 10 18 207 11 minecraft:terracotta
execute if score #zs room matches 4 run fill 18 208 10 18 208 11 minecraft:red_sand
execute if score #zs room matches 4 positioned 7 201 18 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 4 positioned 4 201 12 run function rlk:room/prop/sd_rock
execute if score #zs room matches 4 positioned 5 201 3 run function rlk:room/prop/sd_palm
execute if score #zs room matches 4 positioned 3 201 -2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 13 203 17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 12 201 2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 13 201 -7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned 10 201 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 17 201 5 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned 17 203 16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 15 202 0 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 9 201 5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 2 201 -15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 11 202 15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 3 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 5 201 0 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 16 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 run setblock 4 208 6 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 18 209 -3 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 18 209 -2 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 18 209 9 minecraft:dead_bush keep
return 5
