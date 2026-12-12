# 구역 건설 (normal29_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -8 200 -7 -4 200 -4 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -19 200 -13 -18 200 -12 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 200 -13 -18 200 -11 minecraft:sand
execute if score #zs room matches 2 run fill -20 205 -20 -20 207 -19 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 202 -13 -20 204 -8 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -20 209 -2 -20 210 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 205 -3 -20 207 -3 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 206 -11 -20 206 -10 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 204 -4 -1 204 -3 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 206 -7 -1 208 -7 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 209 -10 -1 210 -7 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 205 -20 -1 207 -17 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -18 201 -20 -17 202 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -14 209 -20 -12 210 -20 minecraft:terracotta
execute if score #zs room matches 2 run fill -9 208 -20 -8 210 -20 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -16 209 -1 -15 210 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -19 203 -1 -14 205 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -13 201 -1 -10 202 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -11 209 -1 -10 209 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -6 204 -1 -4 205 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -14 201 -5 -9 201 -5 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -4 -15 201 -4 minecraft:red_sand
execute if score #zs room matches 2 run fill -9 201 -4 -9 201 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -3 -19 201 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill -8 201 -3 -8 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -14 201 -4 -10 201 -4 minecraft:sandstone
execute if score #zs room matches 2 run fill -14 202 -4 -10 202 -4 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 -3 -15 201 -3 minecraft:sandstone
execute if score #zs room matches 2 run fill -18 202 -3 -15 202 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill -10 201 -3 -10 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill -10 202 -3 -10 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -2 -18 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 -2 -18 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -9 201 -2 -9 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill -9 202 -2 -9 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -14 201 -3 -11 202 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill -14 203 -3 -11 203 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -2 -15 202 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill -17 203 -2 -15 203 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -3 201 -4 -2 206 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -3 207 -4 -2 207 -2 minecraft:red_sand
execute if score #zs room matches 2 positioned -14 201 -15 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned -12 201 -14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -3 201 -13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -10 201 -16 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -16 203 -3 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -3 201 -7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -15 201 -8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -15 201 -10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -17 201 -14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock -2 208 -4 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -2 208 -3 minecraft:dead_bush keep
return 3
