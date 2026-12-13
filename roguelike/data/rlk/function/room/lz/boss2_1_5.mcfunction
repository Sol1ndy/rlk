# 구역 건설 (boss2_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 15 200 1 16 200 2 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 12 200 11 16 200 13 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 0 209 3 0 210 6 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 0 207 9 0 207 13 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 210 8 0 210 9 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 19 201 3 19 204 6 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 19 201 3 19 201 8 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 19 203 12 19 204 14 minecraft:sandstone
execute if score #zs room matches 2 run fill 7 205 0 8 208 0 minecraft:sandstone
execute if score #zs room matches 2 run fill 14 201 0 17 204 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 5 208 0 7 210 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 10 204 0 13 207 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 6 209 19 6 210 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 3 206 19 4 208 19 minecraft:sandstone
execute if score #zs room matches 2 run fill 14 202 19 16 204 19 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 1 201 5 2 201 15 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 6 4 201 14 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 7 5 201 13 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 4 4 207 5 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 3 208 4 4 208 5 minecraft:red_sand
execute if score #zs room matches 2 positioned 9 201 15 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned 18 201 15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 14 201 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 17 201 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 2 202 14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 9 201 13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 17 201 6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 5 201 17 run function rlk:room/prop/sd_dry
return 3
