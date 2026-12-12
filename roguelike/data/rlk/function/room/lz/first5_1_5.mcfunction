# 구역 건설 (first5_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 1 200 7 5 200 9 minecraft:sand
execute if score #zs room matches 2 run fill 3 200 6 5 200 8 minecraft:sand
execute if score #zs room matches 2 run fill 13 200 11 14 200 13 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 0 205 0 0 205 4 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 0 206 11 0 209 13 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 206 11 0 207 11 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 19 205 5 19 205 5 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 19 203 0 19 206 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 19 202 4 19 205 8 minecraft:sandstone
execute if score #zs room matches 2 run fill 16 209 0 17 209 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 5 207 0 10 209 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 8 210 0 13 210 0 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 2 201 0 4 201 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 9 210 19 9 210 19 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 13 203 19 15 206 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 14 201 19 19 202 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 0 204 19 5 207 19 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 7 201 15 13 201 15 minecraft:red_sand
execute if score #zs room matches 2 run fill 7 201 16 8 201 16 minecraft:red_sand
execute if score #zs room matches 2 run fill 14 201 16 18 201 16 minecraft:red_sand
execute if score #zs room matches 2 run fill 7 201 17 7 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill 8 201 18 8 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill 9 201 16 13 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill 9 202 16 13 202 18 minecraft:red_sand
execute if score #zs room matches 2 run fill 8 201 17 8 201 17 minecraft:sandstone
execute if score #zs room matches 2 run fill 8 202 17 8 202 17 minecraft:red_sand
execute if score #zs room matches 2 run fill 14 201 17 18 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill 14 202 17 18 202 18 minecraft:red_sand
execute if score #zs room matches 2 positioned 1 201 12 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned 1 201 13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 17 201 6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 14 201 5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 11 201 2 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 16 201 15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 15 201 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 11 201 5 run function rlk:room/prop/sd_dry
return 3
