# 구역 건설 (levelup4_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:red_sand
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 0 201 -20 18 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 6 200 -12 9 200 -9 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 0 200 -12 4 200 -10 minecraft:sandstone
execute if score #zs room matches 3 run fill -6 200 -9 -5 200 -8 minecraft:sandstone
execute if score #zs room matches 3 run fill -20 208 -7 -20 209 -4 minecraft:terracotta
execute if score #zs room matches 3 run fill -20 208 -20 -20 210 -16 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill -20 202 -10 -20 204 -7 minecraft:sandstone
execute if score #zs room matches 3 run fill -20 201 -9 -20 203 -5 minecraft:sandstone
execute if score #zs room matches 3 run fill -17 205 -20 -15 208 -20 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill -12 208 -20 -11 210 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -17 201 -20 -13 201 -20 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill -7 204 -1 -5 207 -1 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill -14 204 -1 -9 205 -1 minecraft:sandstone
execute if score #zs room matches 3 run fill -19 203 -1 -14 204 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -12 210 -1 -7 210 -1 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill -4 207 -1 -1 210 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 3 run fill -3 202 -1 -1 205 -1 minecraft:sandstone
execute if score #zs room matches 3 run fill 19 209 -11 19 210 -11 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 19 206 -9 19 209 -8 minecraft:sandstone
execute if score #zs room matches 3 run fill 19 201 -3 19 202 -3 minecraft:sandstone
execute if score #zs room matches 3 run fill 19 208 -10 19 209 -5 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 12 206 -20 12 208 -20 minecraft:sandstone
execute if score #zs room matches 3 run fill 12 206 -20 14 208 -20 minecraft:sandstone
execute if score #zs room matches 3 run fill 13 205 -20 16 206 -20 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 14 202 -20 15 204 -20 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 3 209 -20 7 210 -20 minecraft:terracotta
execute if score #zs room matches 3 run fill 4 210 -20 4 210 -20 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 2 209 -1 2 209 -1 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 2 205 -1 5 208 -1 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 1 202 -1 5 202 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -19 201 -19 -18 201 -19 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 -18 -19 201 -18 minecraft:red_sand
execute if score #zs room matches 4 run fill -8 201 -17 -8 201 -15 minecraft:red_sand
execute if score #zs room matches 4 run fill -14 201 -15 -9 201 -15 minecraft:red_sand
execute if score #zs room matches 4 run fill -15 201 -14 -15 201 -6 minecraft:red_sand
execute if score #zs room matches 4 run fill 5 201 -10 5 201 -6 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 -7 -19 201 -6 minecraft:red_sand
execute if score #zs room matches 4 run fill -18 201 -6 -16 201 -6 minecraft:red_sand
execute if score #zs room matches 4 run fill 6 201 -6 11 201 -6 minecraft:red_sand
execute if score #zs room matches 4 run fill -5 201 -5 4 201 -5 minecraft:red_sand
execute if score #zs room matches 4 run fill 11 201 -5 11 201 -3 minecraft:red_sand
execute if score #zs room matches 4 run fill -5 201 -4 -4 201 -4 minecraft:red_sand
execute if score #zs room matches 4 run fill -5 201 -3 -5 201 -2 minecraft:red_sand
execute if score #zs room matches 4 run fill 10 201 -3 10 201 -2 minecraft:red_sand
execute if score #zs room matches 4 run fill -4 201 -2 -4 201 -2 minecraft:red_sand
execute if score #zs room matches 4 run fill -17 201 -19 -13 201 -19 minecraft:sandstone
execute if score #zs room matches 4 run fill -17 202 -19 -13 202 -19 minecraft:red_sand
execute if score #zs room matches 4 run fill -18 201 -18 -16 201 -18 minecraft:sandstone
execute if score #zs room matches 4 run fill -18 202 -18 -16 202 -18 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 -17 -17 201 -17 minecraft:sandstone
execute if score #zs room matches 4 run fill -19 202 -17 -17 202 -17 minecraft:red_sand
execute if score #zs room matches 4 run fill -11 201 -17 -9 201 -16 minecraft:sandstone
execute if score #zs room matches 4 run fill -11 202 -17 -9 202 -16 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 -16 -18 201 -16 minecraft:sandstone
execute if score #zs room matches 4 run fill -19 202 -16 -18 202 -16 minecraft:red_sand
execute if score #zs room matches 4 run fill -14 201 -16 -12 201 -16 minecraft:sandstone
execute if score #zs room matches 4 run fill -14 202 -16 -12 202 -16 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 -15 -19 201 -15 minecraft:sandstone
execute if score #zs room matches 4 run fill -19 202 -15 -19 202 -15 minecraft:red_sand
execute if score #zs room matches 4 run fill -15 201 -15 -15 201 -15 minecraft:sandstone
execute if score #zs room matches 4 run fill -15 202 -15 -15 202 -15 minecraft:red_sand
execute if score #zs room matches 4 run fill -16 201 -14 -16 201 -7 minecraft:sandstone
execute if score #zs room matches 4 run fill -16 202 -14 -16 202 -7 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 -9 -19 201 -8 minecraft:sandstone
execute if score #zs room matches 4 run fill -19 202 -9 -19 202 -8 minecraft:red_sand
execute if score #zs room matches 4 run fill -18 201 -8 -17 201 -7 minecraft:sandstone
execute if score #zs room matches 4 run fill -18 202 -8 -17 202 -7 minecraft:red_sand
execute if score #zs room matches 4 run fill 5 201 -5 10 201 -5 minecraft:sandstone
execute if score #zs room matches 4 run fill 5 202 -5 10 202 -5 minecraft:red_sand
execute if score #zs room matches 4 run fill -3 201 -4 4 201 -4 minecraft:sandstone
execute if score #zs room matches 4 run fill -3 202 -4 4 202 -4 minecraft:red_sand
execute if score #zs room matches 4 run fill 9 201 -4 10 201 -4 minecraft:sandstone
execute if score #zs room matches 4 run fill 9 202 -4 10 202 -4 minecraft:red_sand
execute if score #zs room matches 4 run fill -4 201 -3 -3 201 -3 minecraft:sandstone
execute if score #zs room matches 4 run fill -4 202 -3 -3 202 -3 minecraft:red_sand
execute if score #zs room matches 4 run fill 9 201 -3 9 201 -2 minecraft:sandstone
execute if score #zs room matches 4 run fill 9 202 -3 9 202 -2 minecraft:red_sand
execute if score #zs room matches 4 run fill -3 201 -2 -3 201 -2 minecraft:sandstone
execute if score #zs room matches 4 run fill -3 202 -2 -3 202 -2 minecraft:red_sand
execute if score #zs room matches 4 run fill 5 201 -2 8 201 -2 minecraft:sandstone
execute if score #zs room matches 4 run fill 5 202 -2 8 202 -2 minecraft:red_sand
execute if score #zs room matches 4 run fill -15 201 -18 -13 202 -17 minecraft:sandstone
execute if score #zs room matches 4 run fill -15 203 -18 -13 203 -17 minecraft:red_sand
execute if score #zs room matches 4 run fill -16 201 -17 -16 202 -15 minecraft:sandstone
execute if score #zs room matches 4 run fill -16 203 -17 -16 203 -15 minecraft:red_sand
execute if score #zs room matches 4 run fill -12 201 -17 -12 202 -17 minecraft:sandstone
execute if score #zs room matches 4 run fill -12 203 -17 -12 203 -17 minecraft:red_sand
execute if score #zs room matches 4 run fill -17 201 -16 -17 202 -9 minecraft:sandstone
execute if score #zs room matches 4 run fill -17 203 -16 -17 203 -9 minecraft:red_sand
execute if score #zs room matches 4 run fill -15 201 -16 -15 202 -16 minecraft:sandstone
execute if score #zs room matches 4 run fill -15 203 -16 -15 203 -16 minecraft:red_sand
execute if score #zs room matches 4 run fill -18 201 -15 -18 202 -9 minecraft:sandstone
execute if score #zs room matches 4 run fill -18 203 -15 -18 203 -9 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 -14 -19 202 -10 minecraft:sandstone
execute if score #zs room matches 4 run fill -19 203 -14 -19 203 -10 minecraft:red_sand
execute if score #zs room matches 4 run fill 5 201 -4 8 202 -3 minecraft:sandstone
execute if score #zs room matches 4 run fill 5 203 -4 8 203 -3 minecraft:red_sand
execute if score #zs room matches 4 run fill -2 201 -3 4 202 -2 minecraft:sandstone
execute if score #zs room matches 4 run fill -2 203 -3 4 203 -2 minecraft:red_sand
execute if score #zs room matches 4 run fill 10 201 -17 11 206 -16 minecraft:terracotta
execute if score #zs room matches 4 run fill 10 207 -17 11 207 -16 minecraft:red_sand
execute if score #zs room matches 4 run fill -12 201 -19 -10 207 -18 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -12 208 -19 -10 208 -18 minecraft:red_sand
execute if score #zs room matches 4 run fill 2 201 -19 2 207 -17 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 2 208 -19 2 208 -17 minecraft:red_sand
execute if score #zs room matches 4 run fill 6 201 -19 7 207 -17 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 6 208 -19 7 208 -17 minecraft:red_sand
execute if score #zs room matches 4 run fill -9 201 -18 -7 207 -18 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -9 208 -18 -7 208 -18 minecraft:red_sand
execute if score #zs room matches 4 run fill 3 201 -18 5 207 -17 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 3 208 -18 5 208 -17 minecraft:red_sand
execute if score #zs room matches 4 run fill -9 201 -19 -7 207 -19 minecraft:terracotta
execute if score #zs room matches 4 run fill -9 208 -19 -7 208 -19 minecraft:red_sand
execute if score #zs room matches 4 run fill 3 201 -19 5 207 -19 minecraft:terracotta
execute if score #zs room matches 4 run fill 3 208 -19 5 208 -19 minecraft:red_sand
execute if score #zs room matches 4 positioned 17 201 -19 run function rlk:room/prop/sd_rock
execute if score #zs room matches 4 positioned 14 201 -11 run function rlk:room/prop/sd_pots
execute if score #zs room matches 4 positioned -4 201 -19 run function rlk:room/prop/sd_rock
execute if score #zs room matches 4 positioned 12 201 -6 run function rlk:room/prop/sd_rock
execute if score #zs room matches 4 positioned 1 201 -17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 4 202 -5 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned 4 201 -9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -13 201 -3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 9 201 -15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned 18 201 -9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -12 201 -2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 18 201 -14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 13 201 -7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned 14 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 13 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 14 201 -17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -15 202 -6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 run setblock -12 209 -18 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock -11 209 -19 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock -10 209 -19 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock -9 209 -19 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock -8 209 -19 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 3 209 -19 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 5 209 -19 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 6 209 -19 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 6 209 -18 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 7 209 -17 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 10 208 -17 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 11 208 -17 minecraft:dead_bush keep
return 5
