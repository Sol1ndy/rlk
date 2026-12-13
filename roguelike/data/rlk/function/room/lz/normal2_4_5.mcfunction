# 구역 건설 (normal2_4, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 7 200 -3 11 200 -2 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 0 210 -9 0 210 -4 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 205 -7 0 208 -5 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 0 205 -5 0 208 -5 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 0 205 -20 0 208 -18 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 0 207 -10 0 208 -6 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 209 -20 0 209 -17 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 19 201 -7 19 201 -3 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 201 -6 19 203 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 19 201 -15 19 202 -15 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 19 204 -17 19 205 -14 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 202 -17 19 202 -12 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 9 210 -20 13 210 -20 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 3 208 -20 8 210 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 4 202 -20 6 203 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 16 204 -20 19 205 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill 5 201 -20 10 203 -20 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 15 210 -1 19 210 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill 4 209 -1 5 209 -1 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 7 201 -1 11 204 -1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 9 209 -1 12 210 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill 15 208 -1 17 210 -1 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 1 run fill 8 201 -19 14 201 -19 minecraft:red_sand
execute if score #zs room matches 1 run fill 8 201 -18 13 201 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill 7 201 -17 7 201 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 -11 5 201 -11 minecraft:red_sand
execute if score #zs room matches 1 run fill 5 201 -10 5 201 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 -8 1 201 -8 minecraft:red_sand
execute if score #zs room matches 1 run fill 4 201 -7 4 201 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 -6 3 201 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 -4 3 201 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 -10 4 201 -9 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 202 -10 4 202 -9 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 -8 4 201 -8 minecraft:sandstone
execute if score #zs room matches 1 run fill 2 202 -8 4 202 -8 minecraft:red_sand
execute if score #zs room matches 1 run fill 2 201 -7 3 201 -7 minecraft:sandstone
execute if score #zs room matches 1 run fill 2 202 -7 3 202 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 -7 1 207 -7 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 1 208 -7 1 208 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 -4 1 207 -4 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 1 208 -4 1 208 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill 1 201 -6 1 207 -5 minecraft:terracotta
execute if score #zs room matches 1 run fill 1 208 -6 1 208 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 186 -20 5 199 -13 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 186 -19 4 186 -14 minecraft:sandstone
execute if score #zs room matches 1 run fill 1 187 -19 4 188 -14 minecraft:sand
execute if score #zs room matches 2 run fill 1 189 -19 4 201 -14 minecraft:air
execute if score #zs room matches 3 positioned 3 203 -9 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 3 positioned 5 201 -19 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 3 positioned 16 201 -5 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 3 positioned 5 201 -19 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned 5 201 -18 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned 10 202 -19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned 17 201 -3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned 5 201 -19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned 15 201 -16 run function rlk:room/prop/sd_dry
return 4
