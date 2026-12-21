# 구역 건설 (first8_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -11 200 -6 -7 200 -5 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -4 200 -5 -2 200 -4 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 205 -19 -20 207 -19 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 203 -10 -20 204 -10 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -20 210 -3 -20 210 -3 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 207 -15 -20 207 -11 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -20 208 -9 -20 209 -5 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -20 203 -13 -20 206 -8 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -1 206 -11 -1 209 -7 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -1 203 -18 -1 206 -15 minecraft:terracotta
execute if score #zs room matches 2 run fill -1 203 -8 -1 204 -7 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 206 -7 -1 208 -4 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 209 -3 -1 210 -1 minecraft:terracotta
execute if score #zs room matches 2 run fill -1 210 -11 -1 210 -7 minecraft:sandstone
execute if score #zs room matches 2 run fill -5 206 -20 -1 208 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -19 201 -20 -19 201 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -13 202 -20 -11 202 -20 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -18 210 -20 -18 210 -20 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 204 -1 -16 207 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -4 206 -1 -3 207 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -10 209 -1 -6 210 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -14 207 -1 -9 208 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -18 201 -19 -18 201 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -15 -17 201 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill -16 201 -13 -15 201 -13 minecraft:red_sand
execute if score #zs room matches 2 run fill -15 201 -12 -15 201 -10 minecraft:red_sand
execute if score #zs room matches 2 run fill -16 201 -10 -16 201 -9 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -9 -17 201 -9 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -19 -19 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 -19 -19 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 -15 -18 201 -14 minecraft:sandstone
execute if score #zs room matches 2 run fill -18 202 -15 -18 202 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -13 -17 201 -13 minecraft:sandstone
execute if score #zs room matches 2 run fill -17 202 -13 -17 202 -13 minecraft:red_sand
execute if score #zs room matches 2 run fill -16 201 -12 -16 201 -11 minecraft:sandstone
execute if score #zs room matches 2 run fill -16 202 -12 -16 202 -11 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -11 -17 201 -10 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 -11 -17 202 -10 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -15 -19 202 -12 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 203 -15 -19 203 -12 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 -13 -18 202 -12 minecraft:sandstone
execute if score #zs room matches 2 run fill -18 203 -13 -18 203 -12 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -12 -17 202 -12 minecraft:sandstone
execute if score #zs room matches 2 run fill -17 203 -12 -17 203 -12 minecraft:red_sand
execute if score #zs room matches 2 run fill -8 201 -3 -5 206 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -8 207 -3 -5 207 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -7 -16 206 -6 minecraft:terracotta
execute if score #zs room matches 2 run fill -17 207 -7 -16 207 -6 minecraft:red_sand
execute if score #zs room matches 2 positioned -2 201 -9 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 2 positioned -8 201 -17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -6 201 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -15 201 -3 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -12 201 -19 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -14 201 -17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -10 201 -2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -10 201 -6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -3 201 -8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 run setblock -17 208 -6 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -6 208 -2 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -5 208 -3 minecraft:dead_bush keep
return 3
