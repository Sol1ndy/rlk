# 구역 건설 (first11_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 15 200 5 16 200 7 minecraft:sand
execute if score #zs room matches 2 run fill 5 200 1 9 200 2 minecraft:sandstone
execute if score #zs room matches 2 run fill 6 200 8 9 200 11 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 205 15 0 207 15 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 201 3 0 201 8 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 0 210 13 0 210 18 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 205 18 19 205 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 19 207 8 19 208 10 minecraft:terracotta
execute if score #zs room matches 2 run fill 19 209 2 19 209 4 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 19 203 12 19 203 13 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 14 201 0 16 202 0 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 10 202 0 15 205 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 17 208 0 19 209 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 15 203 0 15 205 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 10 209 0 11 210 0 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 3 203 19 5 205 19 minecraft:sandstone
execute if score #zs room matches 2 run fill 14 206 19 16 206 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 11 208 19 15 208 19 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 4 201 3 6 201 3 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 4 2 201 10 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 4 8 201 4 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 5 8 201 5 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 6 1 201 8 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 6 5 201 11 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 9 3 201 10 minecraft:red_sand
execute if score #zs room matches 2 run fill 4 201 10 4 201 11 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 5 5 201 5 minecraft:sandstone
execute if score #zs room matches 2 run fill 5 202 5 5 202 5 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 6 4 201 8 minecraft:sandstone
execute if score #zs room matches 2 run fill 3 202 6 4 202 8 minecraft:red_sand
execute if score #zs room matches 2 run fill 4 201 9 4 201 9 minecraft:sandstone
execute if score #zs room matches 2 run fill 4 202 9 4 202 9 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 4 4 207 5 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 3 208 4 4 208 5 minecraft:red_sand
execute if score #zs room matches 2 positioned 10 201 1 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 2 positioned 5 202 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 5 202 3 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 11 201 4 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 4 201 16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 11 201 8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 run setblock 3 209 4 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 4 209 4 minecraft:dead_bush keep
return 3
