# 구역 건설 (normal4_7, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 4 200 -15 7 200 -13 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 200 -11 3 200 -8 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 3 200 -10 4 200 -9 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 15 200 -16 17 200 -14 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 0 204 -15 0 206 -13 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 205 -15 0 208 -11 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 0 201 -7 0 203 -5 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -19 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 19 210 -7 19 210 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 210 -13 19 210 -8 minecraft:terracotta
execute if score #zs room matches 2 run fill 19 210 -9 19 210 -8 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 14 208 -20 19 210 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 15 201 -20 18 201 -20 minecraft:terracotta
execute if score #zs room matches 2 run fill 13 203 -1 17 203 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 18 209 -1 19 209 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 5 209 -1 9 210 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 15 201 -6 16 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 -5 14 201 -5 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 -4 5 201 -4 minecraft:red_sand
execute if score #zs room matches 2 run fill 17 201 -4 17 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 -3 3 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 4 201 -2 4 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 14 201 -2 14 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 -4 14 201 -4 minecraft:sandstone
execute if score #zs room matches 2 run fill 6 202 -4 14 202 -4 minecraft:red_sand
execute if score #zs room matches 2 run fill 4 201 -3 5 201 -3 minecraft:sandstone
execute if score #zs room matches 2 run fill 4 202 -3 5 202 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill 13 201 -3 14 201 -3 minecraft:sandstone
execute if score #zs room matches 2 run fill 13 202 -3 14 202 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 -2 5 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 5 202 -2 5 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 12 201 -2 13 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 12 202 -2 13 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 -3 12 202 -3 minecraft:sandstone
execute if score #zs room matches 2 run fill 6 203 -3 12 203 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill 13 201 -17 14 207 -16 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 13 208 -17 14 208 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 -2 11 207 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 6 208 -2 11 208 -2 minecraft:red_sand
execute if score #zs room matches 2 positioned 6 201 -16 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned 15 202 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 7 201 -12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 12 201 -17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 3 201 -15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 4 201 -11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock 7 209 -2 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 13 209 -16 minecraft:dead_bush keep
return 3
