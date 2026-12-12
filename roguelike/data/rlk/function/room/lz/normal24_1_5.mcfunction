# 구역 건설 (normal24_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -17 200 -12 -13 200 -10 minecraft:sand
execute if score #zs room matches 2 run fill -10 200 -14 -6 200 -12 minecraft:sand
execute if score #zs room matches 2 run fill -17 200 -15 -16 200 -14 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -7 200 -9 -6 200 -7 minecraft:sand
execute if score #zs room matches 2 run fill -20 204 -18 -20 204 -15 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 204 -10 -20 204 -7 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 208 -8 -20 210 -5 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 210 -17 -1 210 -12 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -1 203 -6 -1 206 -2 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 202 -18 -1 204 -13 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -1 209 -12 -1 210 -7 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 208 -3 -1 210 -2 minecraft:terracotta
execute if score #zs room matches 2 run fill -1 202 -20 -1 202 -16 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -9 207 -20 -6 207 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -8 203 -20 -4 205 -20 minecraft:terracotta
execute if score #zs room matches 2 run fill -16 209 -20 -11 210 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -7 207 -1 -2 209 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -14 208 -1 -10 210 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -12 208 -1 -8 210 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -15 210 -1 -13 210 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -6 208 -1 -6 210 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -7 201 -18 -3 201 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill -9 201 -17 -7 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 -17 -2 201 -8 minecraft:red_sand
execute if score #zs room matches 2 run fill -10 201 -16 -10 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -6 201 -15 -5 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 -14 -5 201 -8 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -19 -16 206 -19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -17 207 -19 -16 207 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill -15 201 -19 -15 206 -19 minecraft:terracotta
execute if score #zs room matches 2 run fill -15 207 -19 -15 207 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill -6 201 -17 -5 207 -16 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -6 208 -17 -5 208 -16 minecraft:red_sand
execute if score #zs room matches 2 positioned -16 201 -13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -15 201 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -14 201 -19 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -17 201 -3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -17 201 -13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -9 201 -19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -16 201 -13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 run setblock -17 208 -19 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -16 208 -19 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -6 209 -16 minecraft:dead_bush keep
return 3
