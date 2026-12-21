# 구역 건설 (normal3_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 39 18 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 21 18 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 21 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 7 200 24 10 200 26 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 205 26 0 206 29 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 0 210 36 0 210 38 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 205 38 0 207 38 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 0 210 20 0 210 23 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 0 201 26 0 202 30 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 19 204 30 19 204 31 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 19 205 32 19 206 32 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 19 205 24 19 208 26 minecraft:terracotta
execute if score #zs room matches 2 run fill 19 201 32 19 202 36 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 19 204 35 19 207 39 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 19 209 22 19 210 23 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 11 206 20 13 207 20 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 204 20 5 207 20 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 5 210 20 6 210 20 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 6 203 20 10 206 20 minecraft:terracotta
execute if score #zs room matches 2 run fill 18 209 20 18 210 20 minecraft:sandstone
execute if score #zs room matches 2 run fill 5 204 20 8 205 20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 12 206 39 13 208 39 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 15 202 39 15 202 39 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 3 205 39 7 208 39 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 204 39 4 204 39 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 21 18 210 38 minecraft:air
execute if score #zs room matches 2 run fill 3 201 21 3 201 25 minecraft:red_sand
execute if score #zs room matches 2 run fill 4 201 26 5 201 26 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 27 4 201 27 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 28 2 201 28 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 21 2 201 27 minecraft:sandstone
execute if score #zs room matches 2 run fill 2 202 21 2 202 27 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 26 1 201 27 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 202 26 1 202 27 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 26 3 201 26 minecraft:sandstone
execute if score #zs room matches 2 run fill 3 202 26 3 202 26 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 21 1 202 25 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 203 21 1 203 25 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 38 5 205 38 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 5 206 38 5 206 38 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 37 7 205 37 minecraft:terracotta
execute if score #zs room matches 2 run fill 5 206 37 7 206 37 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 38 7 205 38 minecraft:terracotta
execute if score #zs room matches 2 run fill 6 206 38 7 206 38 minecraft:red_sand
execute if score #zs room matches 2 positioned 4 201 31 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned 12 201 35 run function rlk:room/prop/sd_palm
execute if score #zs room matches 2 positioned 1 203 27 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned 2 201 37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 17 201 34 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 1 204 22 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 10 201 29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 1 201 29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 9 201 21 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 3 202 22 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 run setblock 5 207 37 minecraft:dead_bush keep
return 3
