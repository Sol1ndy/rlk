# 구역 건설 (levelup9_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 19 -1 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:red_sand
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 0 201 0 18 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 0 201 19 18 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 0 201 1 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 0 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -2 200 7 1 200 9 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -11 200 8 -10 200 10 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -20 208 4 -20 208 8 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -20 208 2 -20 210 7 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill -20 209 0 -20 210 1 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill -20 204 0 -20 204 0 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill -20 210 16 -20 210 19 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill -20 205 0 -20 206 3 minecraft:chiseled_sandstone
execute if score #zs room matches 3 run fill -12 202 0 -7 204 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -8 208 0 -6 209 0 minecraft:sandstone
execute if score #zs room matches 3 run fill -8 203 0 -3 203 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -6 209 0 -2 210 0 minecraft:sandstone
execute if score #zs room matches 3 run fill -7 209 19 -2 210 19 minecraft:red_sandstone
execute if score #zs room matches 3 run fill -5 205 19 -2 207 19 minecraft:red_sandstone
execute if score #zs room matches 3 run fill -17 206 19 -15 208 19 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill -12 203 19 -12 204 19 minecraft:sandstone
execute if score #zs room matches 3 run fill -8 209 19 -4 209 19 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -19 208 19 -16 209 19 minecraft:sandstone
execute if score #zs room matches 4 run fill 19 207 8 19 210 13 minecraft:sandstone
execute if score #zs room matches 4 run fill 19 209 15 19 210 16 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 19 202 6 19 203 7 minecraft:sandstone
execute if score #zs room matches 4 run fill 19 210 3 19 210 6 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 19 206 1 19 206 3 minecraft:terracotta
execute if score #zs room matches 4 run fill 19 202 10 19 204 12 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 3 209 0 4 209 0 minecraft:sandstone
execute if score #zs room matches 4 run fill 14 204 0 14 204 0 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 2 202 0 7 204 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 3 207 0 4 209 0 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 3 210 0 6 210 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 7 205 19 7 205 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 10 207 19 13 210 19 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 3 210 19 3 210 19 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill 12 201 19 13 203 19 minecraft:terracotta
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 1 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill -7 201 1 -7 201 1 minecraft:red_sand
execute if score #zs room matches 4 run fill 13 201 1 15 201 2 minecraft:red_sand
execute if score #zs room matches 4 run fill -8 201 2 -8 201 2 minecraft:red_sand
execute if score #zs room matches 4 run fill 12 201 2 12 201 3 minecraft:red_sand
execute if score #zs room matches 4 run fill 16 201 2 16 201 3 minecraft:red_sand
execute if score #zs room matches 4 run fill -9 201 3 -9 201 5 minecraft:red_sand
execute if score #zs room matches 4 run fill 1 201 3 1 201 5 minecraft:red_sand
execute if score #zs room matches 4 run fill 17 201 3 17 201 7 minecraft:red_sand
execute if score #zs room matches 4 run fill 18 201 4 18 201 6 minecraft:red_sand
execute if score #zs room matches 4 run fill -8 201 5 -7 201 5 minecraft:red_sand
execute if score #zs room matches 4 run fill -4 201 5 0 201 5 minecraft:red_sand
execute if score #zs room matches 4 run fill 10 201 5 13 201 5 minecraft:red_sand
execute if score #zs room matches 4 run fill -6 201 6 -5 201 10 minecraft:red_sand
execute if score #zs room matches 4 run fill 14 201 6 14 201 9 minecraft:red_sand
execute if score #zs room matches 4 run fill 16 201 7 16 201 8 minecraft:red_sand
execute if score #zs room matches 4 run fill 15 201 8 15 201 9 minecraft:red_sand
execute if score #zs room matches 4 run fill -12 201 14 -8 201 14 minecraft:red_sand
execute if score #zs room matches 4 run fill -12 201 15 -12 201 15 minecraft:red_sand
execute if score #zs room matches 4 run fill -9 201 15 -8 201 16 minecraft:red_sand
execute if score #zs room matches 4 run fill -13 201 16 -13 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -12 201 17 -9 201 17 minecraft:red_sand
execute if score #zs room matches 4 run fill -14 201 18 -14 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -12 201 18 -10 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -6 201 1 -3 201 2 minecraft:sandstone
execute if score #zs room matches 4 run fill -6 202 1 -3 202 2 minecraft:red_sand
execute if score #zs room matches 4 run fill -7 201 2 -7 201 4 minecraft:sandstone
execute if score #zs room matches 4 run fill -7 202 2 -7 202 4 minecraft:red_sand
execute if score #zs room matches 4 run fill -8 201 3 -8 201 4 minecraft:sandstone
execute if score #zs room matches 4 run fill -8 202 3 -8 202 4 minecraft:red_sand
execute if score #zs room matches 4 run fill -1 201 3 0 201 4 minecraft:sandstone
execute if score #zs room matches 4 run fill -1 202 3 0 202 4 minecraft:red_sand
execute if score #zs room matches 4 run fill 13 201 3 15 201 4 minecraft:sandstone
execute if score #zs room matches 4 run fill 13 202 3 15 202 4 minecraft:red_sand
execute if score #zs room matches 4 run fill -4 201 4 -2 201 4 minecraft:sandstone
execute if score #zs room matches 4 run fill -4 202 4 -2 202 4 minecraft:red_sand
execute if score #zs room matches 4 run fill 12 201 4 12 201 4 minecraft:sandstone
execute if score #zs room matches 4 run fill 12 202 4 12 202 4 minecraft:red_sand
execute if score #zs room matches 4 run fill 16 201 4 16 201 6 minecraft:sandstone
execute if score #zs room matches 4 run fill 16 202 4 16 202 6 minecraft:red_sand
execute if score #zs room matches 4 run fill -6 201 5 -5 201 5 minecraft:sandstone
execute if score #zs room matches 4 run fill -6 202 5 -5 202 5 minecraft:red_sand
execute if score #zs room matches 4 run fill 14 201 5 15 201 5 minecraft:sandstone
execute if score #zs room matches 4 run fill 14 202 5 15 202 5 minecraft:red_sand
execute if score #zs room matches 4 run fill 15 201 6 15 201 7 minecraft:sandstone
execute if score #zs room matches 4 run fill 15 202 6 15 202 7 minecraft:red_sand
execute if score #zs room matches 4 run fill -11 201 15 -10 201 16 minecraft:sandstone
execute if score #zs room matches 4 run fill -11 202 15 -10 202 16 minecraft:red_sand
execute if score #zs room matches 4 run fill -12 201 16 -12 201 16 minecraft:sandstone
execute if score #zs room matches 4 run fill -12 202 16 -12 202 16 minecraft:red_sand
execute if score #zs room matches 4 run fill -6 201 3 -2 202 3 minecraft:sandstone
execute if score #zs room matches 4 run fill -6 203 3 -2 203 3 minecraft:red_sand
execute if score #zs room matches 4 run fill -6 201 4 -5 202 4 minecraft:sandstone
execute if score #zs room matches 4 run fill -6 203 4 -5 203 4 minecraft:red_sand
execute if score #zs room matches 4 run fill 17 201 14 18 206 15 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 17 207 14 18 207 15 minecraft:red_sand
execute if score #zs room matches 4 run fill 17 201 16 17 206 16 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 17 207 16 17 207 16 minecraft:red_sand
execute if score #zs room matches 4 run fill 18 201 16 18 206 16 minecraft:terracotta
execute if score #zs room matches 4 run fill 18 207 16 18 207 16 minecraft:red_sand
execute if score #zs room matches 4 run fill 0 201 1 2 207 1 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 0 208 1 2 208 1 minecraft:red_sand
execute if score #zs room matches 4 run fill -2 201 2 -1 207 2 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -2 208 2 -1 208 2 minecraft:red_sand
execute if score #zs room matches 4 run fill 10 201 3 11 207 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 10 208 3 11 208 4 minecraft:red_sand
execute if score #zs room matches 4 run fill -2 201 1 -1 207 1 minecraft:terracotta
execute if score #zs room matches 4 run fill -2 208 1 -1 208 1 minecraft:red_sand
execute if score #zs room matches 4 run fill 0 201 2 2 207 2 minecraft:terracotta
execute if score #zs room matches 4 run fill 0 208 2 2 208 2 minecraft:red_sand
execute if score #zs room matches 4 positioned 12 201 16 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 4 positioned -17 201 18 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 4 positioned 15 201 10 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 4 positioned -9 201 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 5 201 3 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned 6 201 1 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned 14 203 5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -9 201 18 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned 12 201 13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -19 201 7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned 18 202 6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 4 201 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 9 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -2 201 15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -18 201 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -17 201 11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 2 201 12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 run setblock -1 209 1 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 10 209 4 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 11 209 4 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 17 208 14 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 17 208 15 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 18 208 14 minecraft:dead_bush keep
return 5
