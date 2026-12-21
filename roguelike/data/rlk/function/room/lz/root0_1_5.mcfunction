# 구역 건설 (root0_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:red_sand
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 0 201 -20 18 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 9 200 -5 11 200 -2 minecraft:sandstone
execute if score #zs room matches 3 run fill -9 200 -11 -7 200 -8 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -14 200 -17 -11 200 -15 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill -20 201 -3 -20 203 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -20 205 -7 -20 207 -6 minecraft:terracotta
execute if score #zs room matches 3 run fill -20 208 -5 -20 210 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -20 209 -4 -20 210 -2 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill -20 210 -10 -20 210 -5 minecraft:red_sandstone
execute if score #zs room matches 3 run fill -20 208 -13 -20 210 -8 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill -1 204 -20 -1 207 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -13 206 -20 -9 206 -20 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -6 206 -20 -1 207 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -13 203 -20 -12 206 -20 minecraft:terracotta
execute if score #zs room matches 4 run fill -7 204 -1 -3 207 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -7 203 -1 -6 205 -1 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -12 201 -1 -8 204 -1 minecraft:terracotta
execute if score #zs room matches 4 run fill -14 210 -1 -13 210 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill 19 204 -10 19 206 -8 minecraft:sandstone
execute if score #zs room matches 4 run fill 19 202 -12 19 202 -11 minecraft:terracotta
execute if score #zs room matches 4 run fill 19 210 -4 19 210 -2 minecraft:sandstone
execute if score #zs room matches 4 run fill 19 208 -18 19 210 -15 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 2 202 -20 2 202 -20 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 1 206 -20 2 206 -20 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill 15 210 -20 15 210 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 8 203 -20 13 205 -20 minecraft:terracotta
execute if score #zs room matches 4 run fill 12 204 -1 14 204 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 9 206 -1 9 206 -1 minecraft:sandstone
execute if score #zs room matches 4 run fill 10 201 -1 12 203 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 8 201 -1 8 203 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill 4 208 -1 6 209 -1 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 4 201 -19 6 201 -18 minecraft:red_sand
execute if score #zs room matches 4 run fill 14 201 -19 16 201 -17 minecraft:red_sand
execute if score #zs room matches 4 run fill 5 201 -17 6 201 -15 minecraft:red_sand
execute if score #zs room matches 4 run fill 14 201 -16 15 201 -15 minecraft:red_sand
execute if score #zs room matches 4 run fill 7 201 -15 13 201 -15 minecraft:red_sand
execute if score #zs room matches 4 run fill 14 201 -14 14 201 -14 minecraft:red_sand
execute if score #zs room matches 4 run fill 16 201 -13 18 201 -3 minecraft:red_sand
execute if score #zs room matches 4 run fill 14 201 -12 15 201 -4 minecraft:red_sand
execute if score #zs room matches 4 run fill -6 201 -10 -5 201 -7 minecraft:red_sand
execute if score #zs room matches 4 run fill -12 201 -6 -7 201 -6 minecraft:red_sand
execute if score #zs room matches 4 run fill -5 201 -6 -5 201 -6 minecraft:red_sand
execute if score #zs room matches 4 run fill 13 201 -6 13 201 -5 minecraft:red_sand
execute if score #zs room matches 4 run fill -12 201 -5 -12 201 -5 minecraft:red_sand
execute if score #zs room matches 4 run fill -4 201 -5 4 201 -5 minecraft:red_sand
execute if score #zs room matches 4 run fill -13 201 -4 -13 201 -2 minecraft:red_sand
execute if score #zs room matches 4 run fill 3 201 -4 4 201 -3 minecraft:red_sand
execute if score #zs room matches 4 run fill -7 201 -3 -6 201 -2 minecraft:red_sand
execute if score #zs room matches 4 run fill 2 201 -3 2 201 -3 minecraft:red_sand
execute if score #zs room matches 4 run fill -12 201 -2 -12 201 -2 minecraft:red_sand
execute if score #zs room matches 4 run fill -8 201 -2 -8 201 -2 minecraft:red_sand
execute if score #zs room matches 4 run fill 7 201 -19 13 201 -16 minecraft:sandstone
execute if score #zs room matches 4 run fill 7 202 -19 13 202 -16 minecraft:red_sand
execute if score #zs room matches 4 run fill -6 201 -6 -6 201 -4 minecraft:sandstone
execute if score #zs room matches 4 run fill -6 202 -6 -6 202 -4 minecraft:red_sand
execute if score #zs room matches 4 run fill -11 201 -5 -7 201 -4 minecraft:sandstone
execute if score #zs room matches 4 run fill -11 202 -5 -7 202 -4 minecraft:red_sand
execute if score #zs room matches 4 run fill -5 201 -5 -5 201 -2 minecraft:sandstone
execute if score #zs room matches 4 run fill -5 202 -5 -5 202 -2 minecraft:red_sand
execute if score #zs room matches 4 run fill -12 201 -4 -12 201 -3 minecraft:sandstone
execute if score #zs room matches 4 run fill -12 202 -4 -12 202 -3 minecraft:red_sand
execute if score #zs room matches 4 run fill -4 201 -4 2 201 -4 minecraft:sandstone
execute if score #zs room matches 4 run fill -4 202 -4 2 202 -4 minecraft:red_sand
execute if score #zs room matches 4 run fill -11 201 -3 -8 201 -3 minecraft:sandstone
execute if score #zs room matches 4 run fill -11 202 -3 -8 202 -3 minecraft:red_sand
execute if score #zs room matches 4 run fill -4 201 -3 1 201 -3 minecraft:sandstone
execute if score #zs room matches 4 run fill -4 202 -3 1 202 -3 minecraft:red_sand
execute if score #zs room matches 4 run fill -11 201 -2 -9 201 -2 minecraft:sandstone
execute if score #zs room matches 4 run fill -11 202 -2 -9 202 -2 minecraft:red_sand
execute if score #zs room matches 4 run fill -4 201 -2 -2 201 -2 minecraft:sandstone
execute if score #zs room matches 4 run fill -4 202 -2 -2 202 -2 minecraft:red_sand
execute if score #zs room matches 4 run fill 3 201 -17 4 207 -16 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 3 208 -17 4 208 -16 minecraft:red_sand
execute if score #zs room matches 4 run fill -1 201 -2 2 207 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -1 208 -2 2 208 -2 minecraft:red_sand
execute if score #zs room matches 4 run fill 3 201 -2 4 207 -2 minecraft:terracotta
execute if score #zs room matches 4 run fill 3 208 -2 4 208 -2 minecraft:red_sand
execute if score #zs room matches 4 positioned 9 201 -6 run function rlk:room/prop/sd_rock
execute if score #zs room matches 4 positioned -8 201 -16 run function rlk:room/prop/sd_palm
execute if score #zs room matches 4 positioned -15 201 -19 run function rlk:room/prop/sd_pots
execute if score #zs room matches 4 positioned -12 201 -16 run function rlk:room/prop/sd_palm
execute if score #zs room matches 4 positioned 15 202 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -6 201 -19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -16 201 -7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -19 201 -7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -15 201 -8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned 4 201 -14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -7 201 -17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -3 203 -2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -17 201 -8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -15 201 -17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 7 201 -2 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned 9 203 -16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 run setblock 1 209 -2 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 3 209 -17 minecraft:dead_bush keep
return 5
