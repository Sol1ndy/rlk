# 구역 건설 (levelup5_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -1 -42 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -59 201 -19 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -19 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -44 200 -10 -42 200 -8 minecraft:sandstone
execute if score #zs room matches 2 run fill -49 200 -15 -45 200 -13 minecraft:sand
execute if score #zs room matches 2 run fill -60 210 -19 -60 210 -15 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -60 202 -3 -60 203 -3 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -60 201 -12 -60 201 -9 minecraft:sandstone
execute if score #zs room matches 2 run fill -41 203 -18 -41 205 -13 minecraft:sandstone
execute if score #zs room matches 2 run fill -41 201 -5 -41 203 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -41 205 -20 -41 207 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill -41 205 -5 -41 207 -2 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -54 208 -20 -51 209 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill -45 205 -20 -42 206 -20 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -50 210 -20 -45 210 -20 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -58 204 -1 -56 206 -1 minecraft:terracotta
execute if score #zs room matches 2 run fill -57 202 -1 -54 205 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -47 206 -1 -46 209 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -58 201 -19 -58 201 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill -50 201 -19 -50 201 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 -18 -59 201 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill -49 201 -18 -49 201 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill -58 201 -16 -58 201 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill -50 201 -16 -50 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -54 201 -15 -51 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -57 201 -14 -55 201 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill -58 201 -10 -58 201 -7 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 -9 -59 201 -8 minecraft:red_sand
execute if score #zs room matches 2 run fill -57 201 -6 -57 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 -4 -59 201 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill -58 201 -3 -58 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -57 201 -19 -57 201 -15 minecraft:sandstone
execute if score #zs room matches 2 run fill -57 202 -19 -57 202 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -52 201 -19 -51 201 -19 minecraft:sandstone
execute if score #zs room matches 2 run fill -52 202 -19 -51 202 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill -51 201 -18 -51 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill -51 202 -18 -51 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill -58 201 -17 -58 201 -17 minecraft:sandstone
execute if score #zs room matches 2 run fill -58 202 -17 -58 202 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill -50 201 -17 -50 201 -17 minecraft:sandstone
execute if score #zs room matches 2 run fill -50 202 -17 -50 202 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill -54 201 -16 -52 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill -54 202 -16 -52 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 -15 -55 201 -15 minecraft:sandstone
execute if score #zs room matches 2 run fill -56 202 -15 -55 202 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 -7 -59 201 -5 minecraft:sandstone
execute if score #zs room matches 2 run fill -59 202 -7 -59 202 -5 minecraft:red_sand
execute if score #zs room matches 2 run fill -58 201 -6 -58 201 -4 minecraft:sandstone
execute if score #zs room matches 2 run fill -58 202 -6 -58 202 -4 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 -18 -52 202 -17 minecraft:sandstone
execute if score #zs room matches 2 run fill -56 203 -18 -52 203 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 -16 -55 202 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill -56 203 -16 -55 203 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 -19 -53 207 -19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -56 208 -19 -53 208 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill -48 201 -17 -47 207 -16 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -48 208 -17 -47 208 -16 minecraft:red_sand
execute if score #zs room matches 2 positioned -55 201 -6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -50 201 -7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -46 201 -5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -46 201 -13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -53 201 -13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -51 201 -10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock -55 209 -19 minecraft:dead_bush keep
return 3
