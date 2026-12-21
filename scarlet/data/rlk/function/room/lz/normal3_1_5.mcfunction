# 구역 건설 (normal3_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 9 200 12 11 200 15 minecraft:sandstone
execute if score #zs room matches 2 run fill 12 200 15 15 200 17 minecraft:sand
execute if score #zs room matches 2 run fill 0 205 7 0 206 11 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 0 204 15 0 206 15 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 210 7 0 210 8 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 210 0 0 210 1 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 201 1 19 204 1 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 205 9 19 206 11 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 19 207 13 19 207 15 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 19 208 8 19 210 9 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 4 205 0 5 208 0 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 2 209 0 2 210 0 minecraft:terracotta
execute if score #zs room matches 2 run fill 8 209 0 11 210 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 5 208 0 7 209 0 minecraft:sandstone
execute if score #zs room matches 2 run fill 4 204 0 5 206 0 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 11 202 19 15 203 19 minecraft:sandstone
execute if score #zs room matches 2 run fill 17 209 19 17 210 19 minecraft:terracotta
execute if score #zs room matches 2 run fill 17 206 19 17 208 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 15 206 19 16 209 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 9 209 19 14 210 19 minecraft:terracotta
execute if score #zs room matches 2 run fill 3 205 19 4 205 19 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 1 201 11 5 201 11 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 12 1 201 12 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 12 5 201 13 minecraft:red_sand
execute if score #zs room matches 2 run fill 4 201 13 4 201 13 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 14 3 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 12 4 201 12 minecraft:sandstone
execute if score #zs room matches 2 run fill 2 202 12 4 202 12 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 13 3 201 13 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 202 13 3 202 13 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 14 2 201 14 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 202 14 2 202 14 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 15 2 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill 2 202 15 2 202 18 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 15 1 202 18 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 203 15 1 203 18 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 8 4 205 9 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 3 206 8 4 206 9 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 4 1 207 5 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 1 208 4 1 208 5 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 3 1 207 3 minecraft:terracotta
execute if score #zs room matches 2 run fill 1 208 3 1 208 3 minecraft:red_sand
execute if score #zs room matches 2 positioned 4 203 12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 9 201 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 2 201 4 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 1 201 6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 7 201 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 1 203 14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 16 201 5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 9 201 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock 1 209 3 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 1 209 5 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 4 207 9 minecraft:dead_bush keep
return 3
