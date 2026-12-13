# 구역 건설 (first7_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 9 200 8 13 200 10 minecraft:sand
execute if score #zs room matches 2 run fill 0 207 12 0 207 16 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 0 202 0 0 204 1 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 0 210 1 0 210 4 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 0 204 3 0 205 3 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 19 205 6 19 208 6 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 19 202 8 19 203 12 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 206 9 19 209 13 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 19 205 3 19 207 7 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 19 208 2 19 209 2 minecraft:terracotta
execute if score #zs room matches 2 run fill 18 204 0 19 207 0 minecraft:terracotta
execute if score #zs room matches 2 run fill 9 205 0 11 205 0 minecraft:terracotta
execute if score #zs room matches 2 run fill 4 206 0 6 209 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 13 205 0 15 207 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 18 210 0 19 210 0 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 14 210 0 14 210 0 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 11 204 19 11 204 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 9 210 19 11 210 19 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 203 19 6 206 19 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 3 201 3 5 201 3 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 4 2 201 4 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 4 7 201 5 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 5 1 201 5 minecraft:red_sand
execute if score #zs room matches 2 run fill 8 201 5 8 201 5 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 6 5 201 13 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 11 1 201 12 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 12 2 201 12 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 13 4 201 13 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 15 13 201 15 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 16 6 201 17 minecraft:red_sand
execute if score #zs room matches 2 run fill 14 201 16 15 201 17 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 18 7 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill 13 201 18 14 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 4 5 201 5 minecraft:sandstone
execute if score #zs room matches 2 run fill 3 202 4 5 202 5 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 5 2 201 6 minecraft:sandstone
execute if score #zs room matches 2 run fill 2 202 5 2 202 6 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 6 1 201 10 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 202 6 1 202 10 minecraft:red_sand
execute if score #zs room matches 2 run fill 4 201 6 4 201 10 minecraft:sandstone
execute if score #zs room matches 2 run fill 4 202 6 4 202 10 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 10 2 201 11 minecraft:sandstone
execute if score #zs room matches 2 run fill 2 202 10 2 202 11 minecraft:red_sand
execute if score #zs room matches 2 run fill 7 201 16 13 201 17 minecraft:sandstone
execute if score #zs room matches 2 run fill 7 202 16 13 202 17 minecraft:red_sand
execute if score #zs room matches 2 run fill 8 201 18 12 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill 8 202 18 12 202 18 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 6 3 202 10 minecraft:sandstone
execute if score #zs room matches 2 run fill 3 203 6 3 203 10 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 7 2 202 9 minecraft:sandstone
execute if score #zs room matches 2 run fill 2 203 7 2 203 9 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 11 4 207 12 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 3 208 11 4 208 12 minecraft:red_sand
execute if score #zs room matches 2 positioned 5 202 15 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned 9 201 3 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 2 positioned 9 201 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 2 201 13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 12 202 15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 1 201 2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 5 202 17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock 3 209 12 minecraft:dead_bush keep
return 3
