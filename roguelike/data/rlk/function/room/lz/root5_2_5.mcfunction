# 구역 건설 (root5_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 20 -1 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 20 -2 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 39 -2 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 21 -2 208 38 minecraft:air
execute if score #zs room matches 2 run fill -19 209 21 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 28 -7 200 29 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -20 203 31 -20 203 31 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 202 32 -20 203 35 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 206 25 -20 209 30 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 210 23 -20 210 25 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 207 31 -1 210 33 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 202 32 -1 205 36 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 210 37 -1 210 37 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 204 38 -1 204 38 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 203 36 -1 203 36 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 208 26 -1 208 28 minecraft:terracotta
execute if score #zs room matches 2 run fill -12 205 20 -12 205 20 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -5 209 20 -2 210 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 205 20 -17 205 20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -15 209 20 -10 210 20 minecraft:terracotta
execute if score #zs room matches 2 run fill -15 202 20 -15 205 20 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 202 39 -16 205 39 minecraft:sandstone
execute if score #zs room matches 2 run fill -9 205 39 -5 207 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -9 206 39 -8 208 39 minecraft:terracotta
execute if score #zs room matches 2 run fill -9 205 39 -5 206 39 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -1 207 39 -1 207 39 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -19 203 39 -18 204 39 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 20 -2 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 21 -2 210 38 minecraft:air
execute if score #zs room matches 2 run fill -4 201 21 -3 201 22 minecraft:red_sand
execute if score #zs room matches 2 run fill -2 201 22 -2 201 22 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 23 -4 201 26 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 26 -5 201 26 minecraft:red_sand
execute if score #zs room matches 2 run fill -3 201 26 -3 201 26 minecraft:red_sand
execute if score #zs room matches 2 run fill -2 201 27 -2 201 30 minecraft:red_sand
execute if score #zs room matches 2 run fill -3 201 23 -2 201 25 minecraft:sandstone
execute if score #zs room matches 2 run fill -3 202 23 -2 202 25 minecraft:red_sand
execute if score #zs room matches 2 run fill -2 201 26 -2 201 26 minecraft:sandstone
execute if score #zs room matches 2 run fill -2 202 26 -2 202 26 minecraft:red_sand
execute if score #zs room matches 2 run fill -15 201 37 -12 206 37 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -15 207 37 -12 207 37 minecraft:red_sand
execute if score #zs room matches 2 run fill -15 201 38 -13 206 38 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -15 207 38 -13 207 38 minecraft:red_sand
execute if score #zs room matches 2 run fill -12 201 38 -12 206 38 minecraft:terracotta
execute if score #zs room matches 2 run fill -12 207 38 -12 207 38 minecraft:red_sand
execute if score #zs room matches 2 positioned -19 201 26 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned -9 201 38 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 2 positioned -14 201 23 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -6 201 34 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -7 201 21 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -12 201 23 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -4 202 25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -9 201 34 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -8 201 38 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -3 201 33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock -13 208 37 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -12 208 37 minecraft:dead_bush keep
return 3
