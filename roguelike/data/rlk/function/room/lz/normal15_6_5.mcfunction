# 구역 건설 (normal15_6, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:red_sand
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 19 18 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 1 200 -14 2 200 -12 minecraft:sand
execute if score #zs room matches 2 run fill 12 200 11 16 200 14 minecraft:sand
execute if score #zs room matches 2 run fill 17 200 6 18 200 7 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 10 200 -4 13 200 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 14 200 12 17 200 13 minecraft:sandstone
execute if score #zs room matches 2 run fill 14 200 -13 16 200 -11 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 0 204 -19 0 207 -14 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 0 203 -2 0 203 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 0 201 -4 0 202 -2 minecraft:terracotta
execute if score #zs room matches 2 run fill 0 202 -15 0 204 -10 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 0 209 -7 0 210 -2 minecraft:terracotta
execute if score #zs room matches 2 run fill 19 210 -7 19 210 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 19 208 -2 19 210 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 19 201 -20 19 201 -18 minecraft:sandstone
execute if score #zs room matches 2 run fill 11 209 -20 16 210 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 8 203 -20 13 206 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 14 202 -20 15 205 -20 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 10 206 -20 15 206 -20 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 2 202 -20 4 203 -20 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 5 208 -20 10 209 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 0 210 15 0 210 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 0 206 17 0 206 19 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 19 205 9 19 207 13 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 19 209 14 19 210 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 19 206 0 19 209 4 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 19 208 0 19 210 2 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 202 4 19 204 8 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 19 201 2 19 202 7 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 3 206 19 5 208 19 minecraft:sandstone
execute if score #zs room matches 2 run fill 14 207 19 18 208 19 minecraft:sandstone
execute if score #zs room matches 2 run fill 3 201 19 5 203 19 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 4 203 19 6 204 19 minecraft:sandstone
execute if score #zs room matches 2 run fill 11 205 19 11 207 19 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 8 201 -19 9 201 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill 15 201 -19 16 201 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill 7 201 -18 8 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill 16 201 -18 17 201 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill 14 201 -17 15 201 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill 13 201 -16 13 201 -8 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 -15 6 201 -7 minecraft:red_sand
execute if score #zs room matches 2 run fill 7 201 -14 7 201 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill 12 201 -9 12 201 -7 minecraft:red_sand
execute if score #zs room matches 2 run fill 7 201 -8 7 201 -7 minecraft:red_sand
execute if score #zs room matches 2 run fill 11 201 -8 11 201 -7 minecraft:red_sand
execute if score #zs room matches 2 run fill 8 201 -7 8 201 -6 minecraft:red_sand
execute if score #zs room matches 2 run fill 9 201 -6 10 201 -6 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 3 5 201 5 minecraft:red_sand
execute if score #zs room matches 2 run fill 15 201 3 15 201 6 minecraft:red_sand
execute if score #zs room matches 2 run fill 4 201 4 4 201 8 minecraft:red_sand
execute if score #zs room matches 2 run fill 16 201 4 16 201 6 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 5 14 201 6 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 7 5 201 9 minecraft:red_sand
execute if score #zs room matches 2 run fill 10 201 -19 14 201 -18 minecraft:sandstone
execute if score #zs room matches 2 run fill 10 202 -19 14 202 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill 9 201 -18 9 201 -17 minecraft:sandstone
execute if score #zs room matches 2 run fill 9 202 -18 9 202 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill 15 201 -18 15 201 -18 minecraft:sandstone
execute if score #zs room matches 2 run fill 15 202 -18 15 202 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill 10 201 -17 13 201 -17 minecraft:sandstone
execute if score #zs room matches 2 run fill 10 202 -17 13 202 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill 11 201 -16 12 201 -10 minecraft:sandstone
execute if score #zs room matches 2 run fill 11 202 -16 12 202 -10 minecraft:red_sand
execute if score #zs room matches 2 run fill 8 201 -14 10 201 -9 minecraft:sandstone
execute if score #zs room matches 2 run fill 8 202 -14 10 202 -9 minecraft:red_sand
execute if score #zs room matches 2 run fill 7 201 -13 7 201 -9 minecraft:sandstone
execute if score #zs room matches 2 run fill 7 202 -13 7 202 -9 minecraft:red_sand
execute if score #zs room matches 2 run fill 11 201 -9 11 201 -9 minecraft:sandstone
execute if score #zs room matches 2 run fill 11 202 -9 11 202 -9 minecraft:red_sand
execute if score #zs room matches 2 run fill 8 201 -8 8 201 -8 minecraft:sandstone
execute if score #zs room matches 2 run fill 8 202 -8 8 202 -8 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 6 5 201 6 minecraft:sandstone
execute if score #zs room matches 2 run fill 5 202 6 5 202 6 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 -2 2 206 1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 1 207 -2 2 207 1 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 2 2 206 3 minecraft:terracotta
execute if score #zs room matches 2 run fill 1 207 2 2 207 3 minecraft:red_sand
execute if score #zs room matches 2 run fill 9 201 -8 10 207 -7 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 9 208 -8 10 208 -7 minecraft:red_sand
execute if score #zs room matches 2 run fill 9 201 -16 10 207 -15 minecraft:terracotta
execute if score #zs room matches 2 run fill 9 208 -16 10 208 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill 7 186 8 19 199 13 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 186 12 6 199 16 minecraft:sandstone
execute if score #zs room matches 2 run fill 8 186 12 19 199 16 minecraft:sandstone
execute if score #zs room matches 2 run fill 8 186 9 18 186 12 minecraft:sandstone
execute if score #zs room matches 2 run fill 8 187 9 18 188 12 minecraft:sand
execute if score #zs room matches 2 run fill 8 189 9 18 201 12 minecraft:air
execute if score #zs room matches 2 run fill 1 186 13 5 186 15 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 187 13 5 188 15 minecraft:sand
execute if score #zs room matches 2 run fill 1 189 13 5 201 15 minecraft:air
execute if score #zs room matches 2 run fill 9 186 13 18 186 15 minecraft:sandstone
execute if score #zs room matches 2 run fill 9 187 13 18 188 15 minecraft:sand
execute if score #zs room matches 3 run fill 9 189 13 18 201 15 minecraft:air
execute if score #zs room matches 4 positioned 15 201 -3 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned 8 202 -19 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned 5 201 18 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 6 positioned 13 202 -14 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 6 positioned 4 201 -4 run function rlk:room/prop/sd_rock
execute if score #zs room matches 6 positioned 3 201 9 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 6 positioned 7 202 6 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 6 positioned 16 201 8 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned 6 202 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 15 201 17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 3 201 -12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 12 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 18 201 -3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 13 201 -1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 18 201 2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 16 201 -7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 18 201 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 7 201 -1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 15 201 -1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 5 201 -15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned 3 201 6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 11 202 -7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned 18 201 -1 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 run setblock 1 208 -1 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 2 208 -2 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 2 208 0 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 9 209 -15 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock 10 209 -8 minecraft:dead_bush keep
return 7
