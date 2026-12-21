# 구역 건설 (normal13_7, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 -53 -7 200 -51 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -11 200 -45 -10 200 -44 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 201 -52 -20 204 -48 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 208 -49 -20 208 -46 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 205 -54 -20 208 -53 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -1 206 -47 -1 207 -44 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -1 204 -52 -1 206 -48 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 205 -51 -1 206 -47 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 202 -43 -1 204 -41 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 210 -54 -1 210 -50 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 201 -54 -1 201 -52 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -13 201 -60 -8 201 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 203 -60 -20 205 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -16 204 -60 -13 205 -60 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -10 201 -60 -6 202 -60 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -10 207 -60 -10 209 -60 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -15 203 -60 -10 204 -60 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -5 207 -41 -2 207 -41 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -5 201 -41 -4 202 -41 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -12 210 -41 -7 210 -41 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -54 -18 201 -42 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -46 -17 201 -43 minecraft:red_sand
execute if score #zs room matches 2 run fill -14 201 -59 -13 205 -59 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -14 206 -59 -13 206 -59 minecraft:red_sand
execute if score #zs room matches 2 run fill -12 201 -58 -9 205 -58 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -12 206 -58 -9 206 -58 minecraft:red_sand
execute if score #zs room matches 2 run fill -12 201 -59 -9 205 -59 minecraft:terracotta
execute if score #zs room matches 2 run fill -12 206 -59 -9 206 -59 minecraft:red_sand
execute if score #zs room matches 2 run fill -14 201 -58 -13 205 -58 minecraft:terracotta
execute if score #zs room matches 2 run fill -14 206 -58 -13 206 -58 minecraft:red_sand
execute if score #zs room matches 2 positioned -16 201 -42 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -14 201 -44 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -5 201 -51 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -10 201 -51 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -3 201 -46 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -17 201 -54 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock -13 207 -58 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -12 207 -59 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -11 207 -58 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -9 207 -58 minecraft:dead_bush keep
return 3
