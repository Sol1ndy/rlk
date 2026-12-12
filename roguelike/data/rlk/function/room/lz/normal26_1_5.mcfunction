# 구역 건설 (normal26_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 1 200 -7 5 200 -6 minecraft:sandstone
execute if score #zs room matches 2 run fill 5 200 -17 7 200 -14 minecraft:sand
execute if score #zs room matches 2 run fill 0 207 -15 0 208 -10 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 0 201 -13 0 203 -12 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 209 -15 0 210 -10 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 0 207 -3 0 210 -3 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 0 208 -14 0 210 -13 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 19 203 -6 19 206 -5 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 210 -19 19 210 -16 minecraft:terracotta
execute if score #zs room matches 2 run fill 19 208 -4 19 210 -2 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 19 204 -10 19 206 -8 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 202 -4 19 205 -2 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 19 210 -14 19 210 -14 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 14 204 -20 14 205 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 8 204 -20 11 207 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill 4 202 -20 9 205 -20 minecraft:terracotta
execute if score #zs room matches 2 run fill 6 204 -1 9 207 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 17 210 -1 17 210 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 10 201 -1 14 202 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 7 207 -1 8 208 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 11 201 -19 12 201 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill 16 201 -19 17 201 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill 11 201 -18 11 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill 17 201 -18 17 201 -12 minecraft:red_sand
execute if score #zs room matches 2 run fill 10 201 -17 10 201 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill 18 201 -17 18 201 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill 12 201 -15 14 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill 16 201 -15 16 201 -12 minecraft:red_sand
execute if score #zs room matches 2 run fill 15 201 -14 15 201 -8 minecraft:red_sand
execute if score #zs room matches 2 run fill 18 201 -14 18 201 -13 minecraft:red_sand
execute if score #zs room matches 2 run fill 16 201 -8 18 201 -8 minecraft:red_sand
execute if score #zs room matches 2 run fill 13 201 -19 15 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill 13 202 -19 15 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill 12 201 -18 12 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill 12 202 -18 12 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill 16 201 -18 16 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill 16 202 -18 16 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill 15 201 -15 15 201 -15 minecraft:sandstone
execute if score #zs room matches 2 run fill 15 202 -15 15 202 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill 18 201 -12 18 201 -9 minecraft:sandstone
execute if score #zs room matches 2 run fill 18 202 -12 18 202 -9 minecraft:red_sand
execute if score #zs room matches 2 run fill 16 201 -11 17 201 -9 minecraft:sandstone
execute if score #zs room matches 2 run fill 16 202 -11 17 202 -9 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 -19 10 206 -19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 6 207 -19 10 207 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 -19 5 206 -19 minecraft:terracotta
execute if score #zs room matches 2 run fill 5 207 -19 5 207 -19 minecraft:red_sand
execute if score #zs room matches 2 positioned 4 201 -6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 14 201 -10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 8 201 -2 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 3 201 -8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 13 201 -3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 10 201 -16 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 run setblock 5 208 -19 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 7 208 -19 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 8 208 -19 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 9 208 -19 minecraft:dead_bush keep
return 3
