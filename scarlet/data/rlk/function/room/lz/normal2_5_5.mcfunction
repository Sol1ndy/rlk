# 구역 건설 (normal2_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 26 200 -6 29 200 -3 minecraft:sand
execute if score #zs room matches 2 run fill 24 200 -12 27 200 -10 minecraft:sandstone
execute if score #zs room matches 2 run fill 26 200 -10 28 200 -7 minecraft:sand
execute if score #zs room matches 2 run fill 27 200 -11 29 200 -10 minecraft:sandstone
execute if score #zs room matches 2 run fill 20 208 -12 20 208 -11 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 20 201 -9 20 203 -7 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 39 201 -13 39 201 -12 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 39 205 -16 39 207 -13 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 39 208 -10 39 208 -6 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 32 208 -20 37 210 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill 34 207 -20 39 209 -20 minecraft:terracotta
execute if score #zs room matches 2 run fill 32 201 -20 36 202 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 26 204 -1 28 207 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 28 203 -1 30 203 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 31 208 -1 34 210 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 31 207 -1 36 209 -1 minecraft:terracotta
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 30 201 -19 32 201 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill 34 201 -19 36 201 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill 29 201 -18 30 201 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill 36 201 -18 37 201 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill 29 201 -16 29 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill 37 201 -16 37 201 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill 30 201 -15 34 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill 36 201 -15 36 201 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill 35 201 -14 35 201 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill 38 201 -8 38 201 -7 minecraft:red_sand
execute if score #zs room matches 2 run fill 35 201 -6 37 201 -6 minecraft:red_sand
execute if score #zs room matches 2 run fill 31 201 -5 34 201 -5 minecraft:red_sand
execute if score #zs room matches 2 run fill 31 201 -4 32 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 33 201 -19 33 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill 33 202 -19 33 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill 31 201 -18 32 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill 31 202 -18 32 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill 34 201 -18 35 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill 34 202 -18 35 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill 30 201 -16 30 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill 30 202 -16 30 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill 36 201 -16 36 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill 36 202 -16 36 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill 35 201 -15 35 201 -15 minecraft:sandstone
execute if score #zs room matches 2 run fill 35 202 -15 35 202 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill 38 201 -6 38 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 38 202 -6 38 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 35 201 -5 37 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 35 202 -5 37 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 33 201 -4 34 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 33 202 -4 34 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 28 201 -2 29 207 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 28 208 -2 29 208 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 30 201 -2 30 207 -2 minecraft:terracotta
execute if score #zs room matches 2 run fill 30 208 -2 30 208 -2 minecraft:red_sand
execute if score #zs room matches 2 positioned 36 203 -5 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 2 positioned 38 201 -19 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 2 positioned 25 201 -6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 28 201 -13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 33 201 -10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 37 202 -15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 28 201 -8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 run setblock 28 209 -2 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 29 209 -2 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 30 209 -2 minecraft:dead_bush keep
return 3
