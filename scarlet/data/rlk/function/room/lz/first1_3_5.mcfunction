# 구역 건설 (first1_3, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -15 200 -50 -13 200 -47 minecraft:sand
execute if score #zs room matches 2 run fill -7 200 -45 -4 200 -44 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -6 200 -52 -4 200 -49 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 202 -43 -20 203 -43 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 201 -49 -20 204 -46 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 201 -50 -20 203 -45 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -20 209 -48 -20 210 -47 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 210 -47 -20 210 -43 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -20 206 -50 -20 209 -48 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 208 -56 -1 210 -53 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 207 -54 -1 208 -49 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 205 -55 -1 207 -51 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 209 -43 -1 209 -42 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -1 208 -49 -1 208 -46 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -13 203 -60 -9 203 -60 minecraft:terracotta
execute if score #zs room matches 2 run fill -10 207 -60 -10 209 -60 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -17 205 -60 -14 205 -60 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -19 203 -41 -15 206 -41 minecraft:sandstone
execute if score #zs room matches 2 run fill -14 201 -41 -12 201 -41 minecraft:sandstone
execute if score #zs room matches 2 run fill -13 207 -41 -10 207 -41 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -9 201 -59 -9 201 -56 minecraft:red_sand
execute if score #zs room matches 2 run fill -8 201 -56 -8 201 -55 minecraft:red_sand
execute if score #zs room matches 2 run fill -7 201 -55 -6 201 -55 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 -54 -2 201 -54 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 -45 -17 201 -42 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -44 -19 201 -42 minecraft:red_sand
execute if score #zs room matches 2 run fill -8 201 -59 -8 201 -57 minecraft:sandstone
execute if score #zs room matches 2 run fill -8 202 -59 -8 202 -57 minecraft:red_sand
execute if score #zs room matches 2 run fill -7 201 -58 -7 201 -56 minecraft:sandstone
execute if score #zs room matches 2 run fill -7 202 -58 -7 202 -56 minecraft:red_sand
execute if score #zs room matches 2 run fill -3 201 -56 -2 201 -55 minecraft:sandstone
execute if score #zs room matches 2 run fill -3 202 -56 -2 202 -55 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 -55 -4 201 -55 minecraft:sandstone
execute if score #zs room matches 2 run fill -5 202 -55 -4 202 -55 minecraft:red_sand
execute if score #zs room matches 2 run fill -7 201 -59 -2 202 -59 minecraft:sandstone
execute if score #zs room matches 2 run fill -7 203 -59 -2 203 -59 minecraft:red_sand
execute if score #zs room matches 2 run fill -6 201 -58 -2 202 -58 minecraft:sandstone
execute if score #zs room matches 2 run fill -6 203 -58 -2 203 -58 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 -57 -2 202 -57 minecraft:sandstone
execute if score #zs room matches 2 run fill -4 203 -57 -2 203 -57 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 -56 -4 202 -56 minecraft:sandstone
execute if score #zs room matches 2 run fill -4 203 -56 -4 203 -56 minecraft:red_sand
execute if score #zs room matches 2 run fill -6 201 -57 -5 207 -57 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -6 208 -57 -5 208 -57 minecraft:red_sand
execute if score #zs room matches 2 run fill -6 201 -56 -5 207 -56 minecraft:terracotta
execute if score #zs room matches 2 run fill -6 208 -56 -5 208 -56 minecraft:red_sand
execute if score #zs room matches 2 positioned -17 201 -47 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -16 201 -43 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -7 203 -56 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -9 202 -59 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -8 201 -45 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -19 201 -53 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -19 201 -59 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -8 201 -49 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock -6 209 -57 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -6 209 -56 minecraft:dead_bush keep
return 3
