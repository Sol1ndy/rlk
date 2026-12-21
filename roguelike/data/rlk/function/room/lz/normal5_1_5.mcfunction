# 구역 건설 (normal5_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -15 200 -6 -13 200 -5 minecraft:sandstone
execute if score #zs room matches 2 run fill -9 200 -11 -8 200 -10 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 203 -16 -20 204 -11 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -20 202 -4 -20 203 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 203 -19 -20 206 -15 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -20 203 -10 -20 205 -10 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -20 204 -14 -20 205 -9 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -20 208 -5 -20 208 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 209 -13 -1 210 -11 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -1 209 -10 -1 210 -9 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 210 -14 -1 210 -9 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -1 208 -13 -1 210 -8 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -14 205 -20 -10 205 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -5 203 -20 -5 204 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -8 202 -20 -3 203 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill -10 207 -20 -5 210 -20 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -3 204 -20 -1 207 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill -13 204 -20 -13 204 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill -16 209 -1 -15 210 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -14 209 -1 -11 210 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -5 203 -1 -4 205 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -4 201 -19 -4 201 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill -3 201 -17 -2 201 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 -7 -17 201 -7 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -6 -17 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -3 201 -19 -2 201 -18 minecraft:sandstone
execute if score #zs room matches 2 run fill -3 202 -19 -2 202 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 -6 -18 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill -18 202 -6 -18 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -5 -19 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 -5 -19 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -9 -19 207 -9 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -19 208 -9 -19 208 -9 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -8 -19 207 -6 minecraft:terracotta
execute if score #zs room matches 2 run fill -19 208 -8 -19 208 -6 minecraft:red_sand
execute if score #zs room matches 2 positioned -15 201 -10 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 2 positioned -15 201 -8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -14 201 -19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -13 201 -13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -3 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -16 201 -2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -7 201 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -17 202 -5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock -19 209 -9 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -19 209 -8 minecraft:dead_bush keep
return 3
