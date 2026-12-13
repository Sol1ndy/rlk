# 구역 건설 (normal27_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 201 -20 0 202 -18 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 0 207 -3 0 209 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 0 208 -5 0 210 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 19 205 -12 19 208 -8 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 202 -10 19 202 -6 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 19 202 -19 19 202 -15 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 207 -10 19 210 -8 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 14 208 -20 19 209 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill 4 204 -20 9 207 -20 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 5 204 -20 5 204 -20 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 4 206 -20 6 209 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 15 206 -1 19 208 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 16 203 -1 19 206 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 9 209 -1 14 209 -1 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 5 202 -1 7 202 -1 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 16 209 -1 17 210 -1 minecraft:terracotta
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -10 5 201 -10 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 -9 1 201 -9 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 -9 5 201 -6 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 -5 9 201 -5 minecraft:red_sand
execute if score #zs room matches 2 run fill 9 201 -4 9 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 8 201 -2 8 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 -9 4 201 -8 minecraft:sandstone
execute if score #zs room matches 2 run fill 2 202 -9 4 202 -8 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 -8 1 201 -6 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 202 -8 1 202 -6 minecraft:red_sand
execute if score #zs room matches 2 run fill 4 201 -7 4 201 -6 minecraft:sandstone
execute if score #zs room matches 2 run fill 4 202 -7 4 202 -6 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 -5 5 201 -5 minecraft:sandstone
execute if score #zs room matches 2 run fill 5 202 -5 5 202 -5 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 -4 1 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 202 -4 1 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 -4 8 201 -4 minecraft:sandstone
execute if score #zs room matches 2 run fill 6 202 -4 8 202 -4 minecraft:red_sand
execute if score #zs room matches 2 run fill 7 201 -3 8 201 -3 minecraft:sandstone
execute if score #zs room matches 2 run fill 7 202 -3 8 202 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 -2 3 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 2 202 -2 3 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 -2 7 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 5 202 -2 7 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 -7 3 202 -3 minecraft:sandstone
execute if score #zs room matches 2 run fill 2 203 -7 3 203 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 -5 1 202 -5 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 203 -5 1 203 -5 minecraft:red_sand
execute if score #zs room matches 2 run fill 4 201 -5 4 202 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 4 203 -5 4 203 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 -4 5 202 -3 minecraft:sandstone
execute if score #zs room matches 2 run fill 5 203 -4 5 203 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 -3 6 202 -3 minecraft:sandstone
execute if score #zs room matches 2 run fill 6 203 -3 6 203 -3 minecraft:red_sand
execute if score #zs room matches 2 positioned 17 201 -4 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned 15 201 -8 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned 13 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 14 201 -16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 12 201 -13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 2 201 -15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 2 203 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 5 201 -17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 8 201 -8 run function rlk:room/prop/sd_bush
return 3
