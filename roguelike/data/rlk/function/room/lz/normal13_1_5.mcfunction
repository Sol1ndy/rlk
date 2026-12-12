# 구역 건설 (normal13_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 5 200 -17 7 200 -16 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 13 200 -3 15 200 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 10 200 -19 14 200 -17 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 0 207 -20 0 207 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 0 203 -19 0 205 -14 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 0 201 -12 0 201 -7 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 0 210 -9 0 210 -4 minecraft:terracotta
execute if score #zs room matches 2 run fill 0 203 -7 0 205 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 207 -7 19 208 -2 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 19 210 -1 19 210 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 204 -3 19 205 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 19 202 -18 19 203 -14 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 4 202 -20 6 203 -20 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 4 205 -20 9 205 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 4 207 -20 5 208 -20 minecraft:terracotta
execute if score #zs room matches 2 run fill 18 210 -20 18 210 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 7 203 -20 7 203 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 17 209 -1 18 209 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 4 206 -1 7 208 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 0 203 -1 5 204 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 9 202 -1 13 203 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 7 206 -1 11 208 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill 5 205 -1 8 205 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -19 3 201 -12 minecraft:red_sand
execute if score #zs room matches 2 run fill 4 201 -14 5 201 -12 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 -11 2 201 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 -11 5 201 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 -9 4 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 -5 7 201 -4 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 -3 6 201 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 -2 2 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 -10 4 207 -10 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 3 208 -10 4 208 -10 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 -11 4 207 -11 minecraft:terracotta
execute if score #zs room matches 2 run fill 3 208 -11 4 208 -11 minecraft:red_sand
execute if score #zs room matches 2 positioned 1 202 -9 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned 8 201 -10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 8 201 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 10 201 -8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 3 202 -17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 14 201 -9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 13 201 -19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 7 201 -10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 run setblock 4 209 -10 minecraft:dead_bush keep
return 3
