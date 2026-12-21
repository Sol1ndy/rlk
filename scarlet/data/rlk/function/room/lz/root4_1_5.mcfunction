# 구역 건설 (root4_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 2 run fill 0 201 -1 18 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -6 200 -4 -3 200 -2 minecraft:sand
execute if score #zs room matches 3 run fill 2 200 -6 4 200 -5 minecraft:sandstone
execute if score #zs room matches 3 run fill -10 200 -14 -9 200 -11 minecraft:sand
execute if score #zs room matches 3 run fill -20 202 -3 -20 202 -3 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -20 203 -17 -20 205 -17 minecraft:red_sandstone
execute if score #zs room matches 3 run fill -20 208 -12 -20 209 -7 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill -20 203 -9 -20 203 -4 minecraft:terracotta
execute if score #zs room matches 3 run fill -5 207 -20 -4 210 -20 minecraft:terracotta
execute if score #zs room matches 3 run fill -15 208 -20 -12 209 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -19 210 -20 -19 210 -20 minecraft:red_sandstone
execute if score #zs room matches 3 run fill -13 208 -20 -12 210 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -9 205 -20 -7 208 -20 minecraft:terracotta
execute if score #zs room matches 3 run fill -18 210 -20 -14 210 -20 minecraft:red_sandstone
execute if score #zs room matches 3 run fill -17 204 -1 -14 204 -1 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill -8 201 -1 -6 201 -1 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill -11 207 -1 -9 209 -1 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill -7 210 -1 -5 210 -1 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill -7 201 -1 -5 204 -1 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 19 201 -15 19 204 -13 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 19 203 -16 19 205 -11 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 19 204 -10 19 204 -9 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 19 204 -17 19 206 -15 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 19 203 -8 19 205 -4 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 19 204 -16 19 204 -11 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 6 203 -20 10 206 -20 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 10 209 -20 12 210 -20 minecraft:sandstone
execute if score #zs room matches 3 run fill 6 201 -20 8 202 -20 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 9 210 -1 11 210 -1 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 6 202 -1 9 203 -1 minecraft:sandstone
execute if score #zs room matches 3 run fill 9 207 -1 13 207 -1 minecraft:sandstone
execute if score #zs room matches 3 run fill 4 210 -1 6 210 -1 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 13 208 -1 13 210 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 3 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 3 run fill 10 201 -19 10 201 -15 minecraft:red_sand
execute if score #zs room matches 3 run fill 9 201 -18 9 201 -15 minecraft:red_sand
execute if score #zs room matches 3 run fill -2 201 -16 -1 201 -15 minecraft:red_sand
execute if score #zs room matches 3 run fill -17 201 -15 -13 201 -15 minecraft:red_sand
execute if score #zs room matches 3 run fill 0 201 -15 4 201 -15 minecraft:red_sand
execute if score #zs room matches 3 run fill 6 201 -15 8 201 -15 minecraft:red_sand
execute if score #zs room matches 3 run fill -18 201 -14 -15 201 -9 minecraft:red_sand
execute if score #zs room matches 3 run fill 5 201 -14 5 201 -11 minecraft:red_sand
execute if score #zs room matches 3 run fill -19 201 -13 -19 201 -10 minecraft:red_sand
execute if score #zs room matches 3 run fill -16 201 -8 -15 201 -7 minecraft:red_sand
execute if score #zs room matches 3 run fill -15 201 -6 -15 201 -4 minecraft:red_sand
execute if score #zs room matches 3 run fill -16 201 -5 -16 201 -3 minecraft:red_sand
execute if score #zs room matches 3 run fill -18 201 -3 -17 201 -2 minecraft:red_sand
execute if score #zs room matches 3 run fill -19 201 -2 -19 201 -2 minecraft:red_sand
execute if score #zs room matches 3 run fill 2 201 -19 3 201 -16 minecraft:sandstone
execute if score #zs room matches 3 run fill 2 202 -19 3 202 -16 minecraft:red_sand
execute if score #zs room matches 3 run fill 4 201 -18 8 201 -16 minecraft:sandstone
execute if score #zs room matches 3 run fill 4 202 -18 8 202 -16 minecraft:red_sand
execute if score #zs room matches 3 run fill 0 201 -16 1 201 -16 minecraft:sandstone
execute if score #zs room matches 3 run fill 0 202 -16 1 202 -16 minecraft:red_sand
execute if score #zs room matches 3 run fill 5 201 -15 5 201 -15 minecraft:sandstone
execute if score #zs room matches 3 run fill 5 202 -15 5 202 -15 minecraft:red_sand
execute if score #zs room matches 3 run fill -19 201 -9 -19 201 -3 minecraft:sandstone
execute if score #zs room matches 3 run fill -19 202 -9 -19 202 -3 minecraft:red_sand
execute if score #zs room matches 3 run fill -18 201 -8 -17 201 -4 minecraft:sandstone
execute if score #zs room matches 3 run fill -18 202 -8 -17 202 -4 minecraft:red_sand
execute if score #zs room matches 3 run fill -16 201 -6 -16 201 -6 minecraft:sandstone
execute if score #zs room matches 3 run fill -16 202 -6 -16 202 -6 minecraft:red_sand
execute if score #zs room matches 3 run fill -2 201 -19 1 207 -17 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -2 208 -19 1 208 -17 minecraft:red_sand
execute if score #zs room matches 3 run fill 6 201 -19 9 207 -19 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 6 208 -19 9 208 -19 minecraft:red_sand
execute if score #zs room matches 3 run fill 4 201 -19 5 207 -19 minecraft:terracotta
execute if score #zs room matches 3 run fill 4 208 -19 5 208 -19 minecraft:red_sand
execute if score #zs room matches 3 positioned -6 201 -8 run function rlk:room/prop/sd_pots
execute if score #zs room matches 3 positioned -6 201 -17 run function rlk:room/prop/sd_pots
execute if score #zs room matches 3 positioned -1 201 -2 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 3 positioned -12 201 -19 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 3 positioned 3 201 -3 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned -11 201 -9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned 7 203 -17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned 15 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned 12 201 -7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned 10 201 -2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -16 201 -17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned 9 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -14 201 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned 4 201 -6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -18 203 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -8 201 -17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -13 201 -13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned -18 202 -10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 run setblock -2 209 -18 minecraft:dead_bush keep
execute if score #zs room matches 3 run setblock -1 209 -19 minecraft:dead_bush keep
execute if score #zs room matches 3 run setblock -1 209 -18 minecraft:dead_bush keep
execute if score #zs room matches 3 run setblock 0 209 -17 minecraft:dead_bush keep
execute if score #zs room matches 3 run setblock 6 209 -19 minecraft:dead_bush keep
return 4
