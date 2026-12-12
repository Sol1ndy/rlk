# 구역 건설 (normal18_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 14 200 -17 17 200 -16 minecraft:sand
execute if score #zs room matches 2 run fill 7 200 -13 9 200 -10 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 0 204 -20 0 206 -19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 0 203 -11 0 206 -7 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 0 207 -5 0 207 -4 minecraft:terracotta
execute if score #zs room matches 2 run fill 0 206 -16 0 207 -11 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 201 -18 19 203 -14 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 19 210 -5 19 210 -5 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 207 -10 19 209 -5 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 12 201 -20 12 202 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 7 202 -20 7 202 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill 9 202 -20 14 203 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 10 205 -20 15 205 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 13 209 -20 14 210 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 14 203 -20 15 206 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 6 209 -1 11 210 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 11 209 -1 11 210 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill 4 201 -1 9 204 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 3 210 -1 8 210 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 3 201 -19 3 201 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill 11 201 -19 11 201 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill 4 201 -17 5 201 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 -16 6 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill 10 201 -16 10 201 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill 7 201 -15 9 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill 4 201 -19 4 201 -18 minecraft:sandstone
execute if score #zs room matches 2 run fill 4 202 -19 4 202 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill 10 201 -19 10 201 -17 minecraft:sandstone
execute if score #zs room matches 2 run fill 10 202 -19 10 202 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 -18 5 201 -18 minecraft:sandstone
execute if score #zs room matches 2 run fill 5 202 -18 5 202 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 -17 6 201 -17 minecraft:sandstone
execute if score #zs room matches 2 run fill 6 202 -17 6 202 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill 9 201 -17 9 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill 9 202 -17 9 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill 7 201 -16 8 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill 7 202 -16 8 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 -19 9 202 -19 minecraft:sandstone
execute if score #zs room matches 2 run fill 5 203 -19 9 203 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 -18 9 202 -18 minecraft:sandstone
execute if score #zs room matches 2 run fill 6 203 -18 9 203 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill 7 201 -17 8 202 -17 minecraft:sandstone
execute if score #zs room matches 2 run fill 7 203 -17 8 203 -17 minecraft:red_sand
execute if score #zs room matches 2 positioned 10 201 -6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 9 201 -12 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 11 202 -19 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 17 201 -17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 6 201 -3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 9 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 13 201 -5 run function rlk:room/prop/sd_dry
return 3
