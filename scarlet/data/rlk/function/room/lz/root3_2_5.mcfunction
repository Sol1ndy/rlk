# 구역 건설 (root3_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 25 200 -5 28 200 -3 minecraft:sand
execute if score #zs room matches 2 run fill 24 200 -16 25 200 -14 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 20 207 -11 20 207 -7 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 20 207 -14 20 210 -14 minecraft:sandstone
execute if score #zs room matches 2 run fill 20 210 -9 20 210 -8 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 20 203 -8 20 204 -3 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 20 208 -18 20 208 -18 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 39 205 -8 39 205 -3 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 39 201 -18 39 202 -15 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 39 205 -10 39 207 -9 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 25 209 -20 28 210 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 23 201 -20 24 204 -20 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 36 207 -20 37 208 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 22 208 -20 26 210 -20 minecraft:terracotta
execute if score #zs room matches 2 run fill 24 207 -1 25 209 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 20 207 -1 25 207 -1 minecraft:terracotta
execute if score #zs room matches 2 run fill 20 207 -1 21 207 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 28 205 -1 28 206 -1 minecraft:terracotta
execute if score #zs room matches 2 run fill 22 208 -1 25 210 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill 30 206 -1 31 206 -1 minecraft:terracotta
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 38 201 -8 38 201 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill 35 201 -6 37 201 -6 minecraft:red_sand
execute if score #zs room matches 2 run fill 31 201 -5 34 201 -5 minecraft:red_sand
execute if score #zs room matches 2 run fill 37 201 -5 37 201 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill 30 201 -4 31 201 -4 minecraft:red_sand
execute if score #zs room matches 2 run fill 31 201 -3 31 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 32 201 -2 32 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 35 201 -5 36 201 -3 minecraft:sandstone
execute if score #zs room matches 2 run fill 35 202 -5 36 202 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill 32 201 -4 34 201 -3 minecraft:sandstone
execute if score #zs room matches 2 run fill 32 202 -4 34 202 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill 33 201 -2 35 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 33 202 -2 35 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 36 201 -2 38 206 -2 minecraft:terracotta
execute if score #zs room matches 2 run fill 36 207 -2 38 207 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 28 201 -17 29 207 -16 minecraft:terracotta
execute if score #zs room matches 2 run fill 28 208 -17 29 208 -16 minecraft:red_sand
execute if score #zs room matches 2 positioned 33 201 -19 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned 29 201 -2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 23 201 -6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 30 201 -17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 27 201 -19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 33 201 -19 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 run setblock 28 209 -16 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 37 208 -2 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 38 208 -2 minecraft:dead_bush keep
return 3
