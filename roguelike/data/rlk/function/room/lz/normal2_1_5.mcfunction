# 구역 건설 (normal2_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 12 200 4 13 200 6 minecraft:sand
execute if score #zs room matches 2 run fill 4 200 12 7 200 13 minecraft:sand
execute if score #zs room matches 2 run fill 0 208 13 0 210 17 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 204 9 0 206 11 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 0 210 17 0 210 18 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 0 206 2 0 206 2 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 207 15 0 207 18 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 206 6 0 208 6 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 19 202 15 19 205 16 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 208 15 19 210 19 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 201 12 19 204 14 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 19 209 7 19 210 11 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 2 204 0 6 204 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 14 204 0 16 206 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 1 210 0 4 210 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 5 204 0 8 207 0 minecraft:sandstone
execute if score #zs room matches 2 run fill 9 207 19 11 208 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 17 208 19 17 210 19 minecraft:sandstone
execute if score #zs room matches 2 run fill 8 203 19 12 204 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 15 210 19 18 210 19 minecraft:terracotta
execute if score #zs room matches 2 run fill 11 204 19 16 207 19 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 16 201 2 18 201 2 minecraft:red_sand
execute if score #zs room matches 2 run fill 16 201 3 16 201 5 minecraft:red_sand
execute if score #zs room matches 2 run fill 15 201 6 15 201 11 minecraft:red_sand
execute if score #zs room matches 2 run fill 16 201 12 18 201 12 minecraft:red_sand
execute if score #zs room matches 2 run fill 17 201 3 18 201 4 minecraft:sandstone
execute if score #zs room matches 2 run fill 17 202 3 18 202 4 minecraft:red_sand
execute if score #zs room matches 2 run fill 17 201 5 17 201 5 minecraft:sandstone
execute if score #zs room matches 2 run fill 17 202 5 17 202 5 minecraft:red_sand
execute if score #zs room matches 2 run fill 16 201 6 16 201 11 minecraft:sandstone
execute if score #zs room matches 2 run fill 16 202 6 16 202 11 minecraft:red_sand
execute if score #zs room matches 2 run fill 17 201 10 18 201 11 minecraft:sandstone
execute if score #zs room matches 2 run fill 17 202 10 18 202 11 minecraft:red_sand
execute if score #zs room matches 2 run fill 18 201 5 18 202 9 minecraft:sandstone
execute if score #zs room matches 2 run fill 18 203 5 18 203 9 minecraft:red_sand
execute if score #zs room matches 2 run fill 17 201 6 17 202 9 minecraft:sandstone
execute if score #zs room matches 2 run fill 17 203 6 17 203 9 minecraft:red_sand
execute if score #zs room matches 2 positioned 17 201 14 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned 16 203 8 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 2 positioned 4 201 15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 3 201 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 6 201 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 11 201 2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 1 201 4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 1 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 18 204 8 run function rlk:room/prop/sd_dry
return 3
