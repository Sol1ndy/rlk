# 구역 건설 (root7_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 29 200 -9 31 200 -7 minecraft:sand
execute if score #zs room matches 2 run fill 20 204 -9 20 204 -6 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 20 206 -2 20 208 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 20 210 -17 20 210 -12 minecraft:terracotta
execute if score #zs room matches 2 run fill 39 205 -9 39 206 -6 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 39 209 -7 39 210 -6 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 39 203 -8 39 205 -4 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 39 206 -3 39 208 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 39 203 -7 39 204 -2 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 39 210 -10 39 210 -8 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 24 202 -20 28 204 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 24 203 -20 28 206 -20 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 26 210 -20 28 210 -20 minecraft:terracotta
execute if score #zs room matches 2 run fill 23 208 -20 27 210 -20 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 30 201 -1 31 204 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 31 209 -1 35 210 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 34 208 -1 37 208 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 28 201 -19 28 201 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill 21 201 -17 25 201 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill 26 201 -16 27 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill 27 201 -19 27 201 -17 minecraft:sandstone
execute if score #zs room matches 2 run fill 27 202 -19 27 202 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill 21 201 -18 26 201 -18 minecraft:sandstone
execute if score #zs room matches 2 run fill 21 202 -18 26 202 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill 26 201 -17 26 201 -17 minecraft:sandstone
execute if score #zs room matches 2 run fill 26 202 -17 26 202 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill 21 201 -19 26 202 -19 minecraft:sandstone
execute if score #zs room matches 2 run fill 21 203 -19 26 203 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill 29 201 -3 29 205 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 29 206 -3 29 206 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 30 201 -3 32 205 -2 minecraft:terracotta
execute if score #zs room matches 2 run fill 30 206 -3 32 206 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 30 201 -17 31 206 -16 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 30 207 -17 31 207 -16 minecraft:red_sand
execute if score #zs room matches 2 positioned 26 201 -12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 21 202 -17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 32 201 -17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 26 201 -13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 27 203 -17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 25 202 -17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 run setblock 29 207 -3 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 30 208 -16 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 30 207 -3 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 30 207 -2 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 31 208 -17 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 32 207 -3 minecraft:dead_bush keep
return 3
