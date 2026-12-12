# 구역 건설 (first9_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -15 200 15 -12 200 18 minecraft:sand
execute if score #zs room matches 2 run fill -3 200 11 -2 200 13 minecraft:sand
execute if score #zs room matches 2 run fill -16 200 1 -15 200 3 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -20 210 16 -20 210 18 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -20 209 17 -20 210 17 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -20 207 4 -20 208 5 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 207 1 -20 209 3 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 203 4 -20 204 6 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 205 15 -1 206 17 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 203 7 -1 206 10 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -1 205 2 -1 207 2 minecraft:terracotta
execute if score #zs room matches 2 run fill -1 201 15 -1 202 17 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 207 4 -1 207 6 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -20 205 0 -20 207 0 minecraft:sandstone
execute if score #zs room matches 2 run fill -17 205 0 -12 205 0 minecraft:sandstone
execute if score #zs room matches 2 run fill -4 201 0 -3 201 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -19 209 19 -18 210 19 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -10 202 19 -7 202 19 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -16 205 19 -12 205 19 minecraft:sandstone
execute if score #zs room matches 2 run fill -14 204 19 -11 207 19 minecraft:sandstone
execute if score #zs room matches 2 run fill -4 206 19 -4 208 19 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -7 201 1 -7 201 2 minecraft:red_sand
execute if score #zs room matches 2 run fill -8 201 2 -8 201 5 minecraft:red_sand
execute if score #zs room matches 2 run fill -7 201 5 -6 201 5 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 6 -5 201 9 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 9 -2 201 9 minecraft:red_sand
execute if score #zs room matches 2 run fill -6 201 1 -2 201 1 minecraft:sandstone
execute if score #zs room matches 2 run fill -6 202 1 -2 202 1 minecraft:red_sand
execute if score #zs room matches 2 run fill -6 201 2 -6 201 2 minecraft:sandstone
execute if score #zs room matches 2 run fill -6 202 2 -6 202 2 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 5 -5 201 5 minecraft:sandstone
execute if score #zs room matches 2 run fill -5 202 5 -5 202 5 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 6 -4 201 8 minecraft:sandstone
execute if score #zs room matches 2 run fill -4 202 6 -4 202 8 minecraft:red_sand
execute if score #zs room matches 2 run fill -3 201 7 -2 201 8 minecraft:sandstone
execute if score #zs room matches 2 run fill -3 202 7 -2 202 8 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 2 -2 202 2 minecraft:sandstone
execute if score #zs room matches 2 run fill -5 203 2 -2 203 2 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 3 -3 202 4 minecraft:sandstone
execute if score #zs room matches 2 run fill -5 203 3 -3 203 4 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 5 -3 202 5 minecraft:sandstone
execute if score #zs room matches 2 run fill -4 203 5 -3 203 5 minecraft:red_sand
execute if score #zs room matches 2 run fill -3 201 6 -2 202 6 minecraft:sandstone
execute if score #zs room matches 2 run fill -3 203 6 -2 203 6 minecraft:red_sand
execute if score #zs room matches 2 run fill -7 201 3 -6 207 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -7 208 3 -6 208 4 minecraft:red_sand
execute if score #zs room matches 2 run fill -2 201 3 -2 207 5 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -2 208 3 -2 208 5 minecraft:red_sand
execute if score #zs room matches 2 positioned -17 201 1 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned -4 201 11 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 2 positioned -11 201 18 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -9 201 9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -4 203 8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -11 201 13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -6 201 16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -13 201 2 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -3 204 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -11 201 17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock -7 209 3 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -6 209 4 minecraft:dead_bush keep
return 3
