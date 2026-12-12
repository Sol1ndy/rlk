# 구역 건설 (normal11_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 -17 -7 200 -15 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -20 206 -12 -20 206 -9 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 210 -9 -20 210 -4 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -20 209 -13 -20 209 -12 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 201 -4 -20 202 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 203 -12 -1 204 -10 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 209 -8 -1 210 -8 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -1 202 -17 -1 202 -15 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 209 -13 -1 210 -12 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 206 -20 -1 207 -17 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -1 201 -3 -1 203 -3 minecraft:terracotta
execute if score #zs room matches 2 run fill -13 207 -20 -9 209 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill -7 208 -20 -5 209 -20 minecraft:terracotta
execute if score #zs room matches 2 run fill -15 206 -20 -11 207 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -7 209 -20 -6 209 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill -16 210 -20 -12 210 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -3 206 -20 -3 207 -20 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -6 203 -1 -2 204 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -13 202 -1 -12 202 -1 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 209 -1 -16 210 -1 minecraft:terracotta
execute if score #zs room matches 2 run fill -16 202 -1 -12 202 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -12 204 -1 -8 207 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -12 208 -1 -9 209 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -15 -17 201 -11 minecraft:red_sand
execute if score #zs room matches 2 run fill -16 201 -14 -16 201 -10 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 -10 -17 201 -7 minecraft:red_sand
execute if score #zs room matches 2 run fill -16 201 -7 -15 201 -7 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -6 -17 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -6 -18 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 -6 -18 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -10 -19 207 -9 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -19 208 -10 -19 208 -9 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -8 -19 207 -7 minecraft:terracotta
execute if score #zs room matches 2 run fill -19 208 -8 -19 208 -7 minecraft:red_sand
execute if score #zs room matches 2 positioned -3 201 -2 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned -17 202 -5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -5 201 -12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -6 201 -19 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -18 203 -6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -9 201 -2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -19 202 -11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -5 201 -5 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -19 202 -12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock -19 209 -9 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -19 209 -7 minecraft:dead_bush keep
return 3
