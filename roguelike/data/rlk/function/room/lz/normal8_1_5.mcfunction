# 구역 건설 (normal8_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -15 200 -15 -13 200 -13 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 206 -20 -20 206 -15 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 202 -20 -20 205 -18 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 205 -13 -20 206 -12 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 202 -17 -20 204 -13 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 206 -15 -20 209 -10 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 203 -16 -1 203 -16 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 208 -18 -1 208 -15 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 201 -12 -1 202 -8 minecraft:sandstone
execute if score #zs room matches 2 run fill -10 209 -20 -9 210 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill -8 210 -20 -4 210 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -10 207 -20 -7 210 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -11 208 -20 -8 208 -20 minecraft:terracotta
execute if score #zs room matches 2 run fill -11 210 -20 -7 210 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -18 204 -20 -18 205 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill -4 201 -1 -4 201 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -18 208 -1 -16 210 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -16 209 -1 -13 210 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -17 205 -1 -12 208 -1 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -19 -18 201 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -18 -17 201 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill -16 201 -17 -16 201 -13 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -13 -17 201 -12 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -12 -18 201 -11 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -17 -18 201 -13 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 -17 -18 202 -13 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -16 -17 201 -14 minecraft:sandstone
execute if score #zs room matches 2 run fill -17 202 -16 -17 202 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill -15 201 -3 -13 207 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -15 208 -3 -13 208 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -7 -16 207 -6 minecraft:terracotta
execute if score #zs room matches 2 run fill -17 208 -7 -16 208 -6 minecraft:red_sand
execute if score #zs room matches 2 positioned -9 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -10 201 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -7 201 -7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -8 201 -4 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -14 201 -14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -13 201 -13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -9 201 -7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -9 201 -6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock -16 209 -7 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -15 209 -2 minecraft:dead_bush keep
return 3
