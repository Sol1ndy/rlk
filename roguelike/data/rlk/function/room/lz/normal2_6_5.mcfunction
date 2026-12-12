# 구역 건설 (normal2_6, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 1 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 26 200 9 29 200 11 minecraft:sand
execute if score #zs room matches 1 run fill 37 200 9 38 200 10 minecraft:sandstone
execute if score #zs room matches 1 run fill 34 200 10 35 200 11 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 20 205 0 20 206 5 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 20 210 4 20 210 5 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 20 208 13 20 210 15 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 210 9 20 210 9 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 20 202 12 20 203 13 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 39 201 17 39 204 19 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 39 206 4 39 206 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 39 204 15 39 204 17 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 39 208 14 39 209 18 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 29 201 0 30 202 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 39 203 0 39 203 0 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 29 202 0 32 205 0 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 31 202 0 35 205 0 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 31 205 0 36 207 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 30 207 19 31 209 19 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 26 206 19 27 207 19 minecraft:sandstone
execute if score #zs room matches 1 run fill 29 206 19 31 206 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 33 202 19 33 205 19 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 1 run fill 22 201 3 23 201 4 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 4 21 201 8 minecraft:red_sand
execute if score #zs room matches 1 run fill 23 201 5 23 201 5 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 6 25 201 6 minecraft:red_sand
execute if score #zs room matches 1 run fill 25 201 7 25 201 9 minecraft:red_sand
execute if score #zs room matches 1 run fill 22 201 8 22 201 9 minecraft:red_sand
execute if score #zs room matches 1 run fill 23 201 9 24 201 9 minecraft:red_sand
execute if score #zs room matches 1 run fill 22 201 5 22 201 7 minecraft:sandstone
execute if score #zs room matches 1 run fill 22 202 5 22 202 7 minecraft:red_sand
execute if score #zs room matches 1 run fill 23 201 6 23 201 8 minecraft:sandstone
execute if score #zs room matches 1 run fill 23 202 6 23 202 8 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 7 24 201 8 minecraft:sandstone
execute if score #zs room matches 1 run fill 24 202 7 24 202 8 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 186 15 39 199 19 minecraft:sandstone
execute if score #zs room matches 1 run fill 31 186 16 38 186 18 minecraft:sandstone
execute if score #zs room matches 1 run fill 31 187 16 38 188 18 minecraft:sand
execute if score #zs room matches 2 run fill 31 189 16 38 201 18 minecraft:air
execute if score #zs room matches 3 positioned 25 201 11 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 3 positioned 36 201 4 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 3 positioned 35 201 11 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 3 positioned 24 201 16 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 3 positioned 25 202 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned 26 201 13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned 27 201 15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned 22 202 4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned 38 201 8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned 23 201 18 run function rlk:room/prop/sd_bush
return 4
