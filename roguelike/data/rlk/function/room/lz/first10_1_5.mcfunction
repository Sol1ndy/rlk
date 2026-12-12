# 구역 건설 (first10_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 10 200 -12 13 200 -9 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 3 200 -9 5 200 -8 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 0 209 -13 0 210 -9 minecraft:terracotta
execute if score #zs room matches 2 run fill 0 205 -18 0 208 -16 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 0 201 -4 0 204 -3 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 210 -11 0 210 -7 minecraft:terracotta
execute if score #zs room matches 2 run fill 19 209 -12 19 210 -9 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 210 -6 19 210 -3 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 19 210 -16 19 210 -15 minecraft:sandstone
execute if score #zs room matches 2 run fill 4 204 -20 5 206 -20 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 11 207 -20 15 207 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 209 -20 5 210 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 4 205 -20 5 205 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 2 206 -20 5 208 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 203 -20 5 206 -20 minecraft:terracotta
execute if score #zs room matches 2 run fill 12 205 -1 17 207 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 18 204 -1 18 207 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 15 207 -1 15 209 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 6 209 -1 11 209 -1 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 12 201 -5 13 201 -4 minecraft:red_sand
execute if score #zs room matches 2 run fill 11 201 -4 11 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 14 201 -4 18 201 -4 minecraft:red_sand
execute if score #zs room matches 2 run fill 12 201 -3 12 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 13 201 -3 18 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 13 202 -3 18 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 13 201 -19 14 205 -19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 13 206 -19 14 206 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill 15 201 -19 16 205 -19 minecraft:terracotta
execute if score #zs room matches 2 run fill 15 206 -19 16 206 -19 minecraft:red_sand
execute if score #zs room matches 2 positioned 7 201 -3 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned 5 201 -15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 11 201 -9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 16 201 -15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 6 201 -4 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 8 201 -5 run function rlk:room/prop/sd_dry
return 3
