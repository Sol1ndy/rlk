# 구역 건설 (levelup8_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill -18 200 16 -17 200 17 minecraft:sand
execute if score #zs room matches 3 run fill -18 200 15 -15 200 17 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill -2 200 9 2 200 12 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 12 200 1 16 200 4 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -20 208 11 -20 208 13 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill -20 201 16 -20 201 19 minecraft:red_sandstone
execute if score #zs room matches 3 run fill -20 209 13 -20 210 14 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill -20 208 17 -20 210 18 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill -16 204 0 -11 205 0 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill -19 202 0 -15 203 0 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill -14 201 0 -11 202 0 minecraft:terracotta
execute if score #zs room matches 3 run fill -6 210 0 -1 210 0 minecraft:terracotta
execute if score #zs room matches 3 run fill -12 204 0 -12 207 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -18 201 0 -16 202 0 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill -6 208 19 -6 208 19 minecraft:sandstone
execute if score #zs room matches 3 run fill -14 203 19 -10 203 19 minecraft:sandstone
execute if score #zs room matches 3 run fill -20 206 19 -19 208 19 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill -12 202 19 -10 205 19 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -18 209 19 -15 210 19 minecraft:red_sandstone
execute if score #zs room matches 4 run fill -20 204 19 -20 206 19 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 19 209 2 19 210 3 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 19 210 14 19 210 15 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 19 203 14 19 203 17 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 19 205 3 19 207 6 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 19 204 5 19 207 10 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 8 201 0 11 201 0 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 15 209 0 16 210 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 9 205 0 9 205 0 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 13 201 0 13 204 0 minecraft:terracotta
execute if score #zs room matches 4 run fill 0 209 0 3 210 0 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 14 210 19 14 210 19 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 4 208 19 4 209 19 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 4 206 19 6 206 19 minecraft:sandstone
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 1 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill -14 201 1 -11 201 1 minecraft:red_sand
execute if score #zs room matches 4 run fill -9 201 1 -6 201 1 minecraft:red_sand
execute if score #zs room matches 4 run fill -15 201 2 -13 201 2 minecraft:red_sand
execute if score #zs room matches 4 run fill -7 201 2 -5 201 2 minecraft:red_sand
execute if score #zs room matches 4 run fill -15 201 3 -14 201 3 minecraft:red_sand
execute if score #zs room matches 4 run fill -6 201 3 -5 201 4 minecraft:red_sand
execute if score #zs room matches 4 run fill -14 201 4 -14 201 5 minecraft:red_sand
execute if score #zs room matches 4 run fill -4 201 4 -4 201 5 minecraft:red_sand
execute if score #zs room matches 4 run fill -13 201 5 -7 201 5 minecraft:red_sand
execute if score #zs room matches 4 run fill -5 201 5 -5 201 8 minecraft:red_sand
execute if score #zs room matches 4 run fill -6 201 6 -6 201 9 minecraft:red_sand
execute if score #zs room matches 4 run fill 14 201 10 15 201 11 minecraft:red_sand
execute if score #zs room matches 4 run fill -5 201 11 -5 201 14 minecraft:red_sand
execute if score #zs room matches 4 run fill 16 201 11 16 201 12 minecraft:red_sand
execute if score #zs room matches 4 run fill -6 201 12 -6 201 13 minecraft:red_sand
execute if score #zs room matches 4 run fill 14 201 12 14 201 13 minecraft:red_sand
execute if score #zs room matches 4 run fill -8 201 14 -7 201 14 minecraft:red_sand
execute if score #zs room matches 4 run fill 7 201 14 13 201 14 minecraft:red_sand
execute if score #zs room matches 4 run fill -9 201 15 -8 201 16 minecraft:red_sand
execute if score #zs room matches 4 run fill -4 201 15 1 201 15 minecraft:red_sand
execute if score #zs room matches 4 run fill 7 201 15 7 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill 0 201 16 1 201 17 minecraft:red_sand
execute if score #zs room matches 4 run fill 17 201 16 17 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -1 201 18 0 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill 8 201 18 8 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill 16 201 18 16 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -10 201 1 -10 201 4 minecraft:sandstone
execute if score #zs room matches 4 run fill -10 202 1 -10 202 4 minecraft:red_sand
execute if score #zs room matches 4 run fill -12 201 2 -11 201 4 minecraft:sandstone
execute if score #zs room matches 4 run fill -12 202 2 -11 202 4 minecraft:red_sand
execute if score #zs room matches 4 run fill -9 201 2 -8 201 4 minecraft:sandstone
execute if score #zs room matches 4 run fill -9 202 2 -8 202 4 minecraft:red_sand
execute if score #zs room matches 4 run fill -13 201 3 -13 201 4 minecraft:sandstone
execute if score #zs room matches 4 run fill -13 202 3 -13 202 4 minecraft:red_sand
execute if score #zs room matches 4 run fill -7 201 3 -7 201 4 minecraft:sandstone
execute if score #zs room matches 4 run fill -7 202 3 -7 202 4 minecraft:red_sand
execute if score #zs room matches 4 run fill -6 201 5 -6 201 5 minecraft:sandstone
execute if score #zs room matches 4 run fill -6 202 5 -6 202 5 minecraft:red_sand
execute if score #zs room matches 4 run fill 15 201 12 15 201 14 minecraft:sandstone
execute if score #zs room matches 4 run fill 15 202 12 15 202 14 minecraft:red_sand
execute if score #zs room matches 4 run fill 16 201 13 16 201 17 minecraft:sandstone
execute if score #zs room matches 4 run fill 16 202 13 16 202 17 minecraft:red_sand
execute if score #zs room matches 4 run fill -6 201 14 -6 201 16 minecraft:sandstone
execute if score #zs room matches 4 run fill -6 202 14 -6 202 16 minecraft:red_sand
execute if score #zs room matches 4 run fill 14 201 14 14 201 14 minecraft:sandstone
execute if score #zs room matches 4 run fill 14 202 14 14 202 14 minecraft:red_sand
execute if score #zs room matches 4 run fill -7 201 15 -7 201 16 minecraft:sandstone
execute if score #zs room matches 4 run fill -7 202 15 -7 202 16 minecraft:red_sand
execute if score #zs room matches 4 run fill -5 201 15 -5 201 18 minecraft:sandstone
execute if score #zs room matches 4 run fill -5 202 15 -5 202 18 minecraft:red_sand
execute if score #zs room matches 4 run fill 8 201 15 13 201 15 minecraft:sandstone
execute if score #zs room matches 4 run fill 8 202 15 13 202 15 minecraft:red_sand
execute if score #zs room matches 4 run fill -4 201 16 -1 201 17 minecraft:sandstone
execute if score #zs room matches 4 run fill -4 202 16 -1 202 17 minecraft:red_sand
execute if score #zs room matches 4 run fill 8 201 16 9 201 17 minecraft:sandstone
execute if score #zs room matches 4 run fill 8 202 16 9 202 17 minecraft:red_sand
execute if score #zs room matches 4 run fill 15 201 16 15 201 18 minecraft:sandstone
execute if score #zs room matches 4 run fill 15 202 16 15 202 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -4 201 18 -2 201 18 minecraft:sandstone
execute if score #zs room matches 4 run fill -4 202 18 -2 202 18 minecraft:red_sand
execute if score #zs room matches 4 run fill 9 201 18 11 201 18 minecraft:sandstone
execute if score #zs room matches 4 run fill 9 202 18 11 202 18 minecraft:red_sand
execute if score #zs room matches 4 run fill 13 201 18 14 201 18 minecraft:sandstone
execute if score #zs room matches 4 run fill 13 202 18 14 202 18 minecraft:red_sand
execute if score #zs room matches 4 run fill 14 201 15 15 202 15 minecraft:sandstone
execute if score #zs room matches 4 run fill 14 203 15 15 203 15 minecraft:red_sand
execute if score #zs room matches 4 run fill 10 201 16 14 202 17 minecraft:sandstone
execute if score #zs room matches 4 run fill 10 203 16 14 203 17 minecraft:red_sand
execute if score #zs room matches 4 run fill 12 201 18 12 202 18 minecraft:sandstone
execute if score #zs room matches 4 run fill 12 203 18 12 203 18 minecraft:red_sand
execute if score #zs room matches 4 run fill 17 201 14 18 207 15 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 17 208 14 18 208 15 minecraft:red_sand
execute if score #zs room matches 4 run fill -9 201 17 -7 207 18 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -9 208 17 -7 208 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -6 201 18 -6 207 18 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -6 208 18 -6 208 18 minecraft:red_sand
execute if score #zs room matches 4 run fill 17 201 12 18 207 13 minecraft:terracotta
execute if score #zs room matches 4 run fill 17 208 12 18 208 13 minecraft:red_sand
execute if score #zs room matches 4 run fill -6 201 17 -6 207 17 minecraft:terracotta
execute if score #zs room matches 4 run fill -6 208 17 -6 208 17 minecraft:red_sand
execute if score #zs room matches 4 positioned 11 201 1 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 4 positioned -8 202 1 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 4 positioned -6 202 9 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 4 positioned 1 201 1 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 4 positioned 16 201 5 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 4 positioned 11 201 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 14 201 2 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned 8 201 6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -4 202 4 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -14 201 18 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -6 202 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 7 201 2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -6 202 4 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned 9 203 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 18 201 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 11 201 6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 18 201 6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 run setblock -9 209 17 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock -6 209 17 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 17 209 14 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 17 209 15 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 18 209 13 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 18 209 15 minecraft:dead_bush keep
return 5
