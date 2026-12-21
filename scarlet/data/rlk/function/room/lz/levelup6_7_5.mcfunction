# 구역 건설 (levelup6_7, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 -20 -60 210 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -41 201 -20 -41 210 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -20 -42 210 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -1 -42 210 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -59 201 -19 -42 209 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -55 201 -15 -54 201 -12 minecraft:sandstone
execute if score #zs room matches 2 run fill -47 201 -10 -43 201 -9 minecraft:sandstone
execute if score #zs room matches 2 run fill -60 204 -3 -60 205 -2 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -60 205 -13 -60 206 -10 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -60 207 -8 -60 210 -3 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -60 210 -16 -60 211 -11 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -60 209 -7 -60 211 -6 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -41 211 -12 -41 211 -7 minecraft:sandstone
execute if score #zs room matches 2 run fill -41 211 -6 -41 211 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -41 204 -10 -41 207 -9 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -60 207 -20 -55 208 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -59 211 -20 -55 211 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -60 204 -20 -55 204 -20 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -55 203 -1 -52 204 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -51 204 -1 -46 205 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -55 203 -1 -55 206 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -58 209 -1 -54 211 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -60 211 -20 -60 211 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 211 -20 -41 211 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 211 -20 -42 211 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 211 -1 -42 211 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 211 -19 -42 211 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 201 -19 -45 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 -14 -46 201 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill -45 201 -13 -43 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -42 201 -8 -42 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 -2 -50 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -44 201 -19 -42 201 -18 minecraft:sandstone
execute if score #zs room matches 2 run fill -44 202 -19 -42 202 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill -44 201 -17 -44 201 -14 minecraft:sandstone
execute if score #zs room matches 2 run fill -44 202 -17 -44 202 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill -45 201 -14 -45 201 -14 minecraft:sandstone
execute if score #zs room matches 2 run fill -45 202 -14 -45 202 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill -43 201 -14 -43 201 -14 minecraft:sandstone
execute if score #zs room matches 2 run fill -43 202 -14 -43 202 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill -42 201 -13 -42 201 -9 minecraft:sandstone
execute if score #zs room matches 2 run fill -42 202 -13 -42 202 -9 minecraft:red_sand
execute if score #zs room matches 2 run fill -43 201 -17 -42 202 -15 minecraft:sandstone
execute if score #zs room matches 2 run fill -43 203 -17 -42 203 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -42 201 -14 -42 202 -14 minecraft:sandstone
execute if score #zs room matches 2 run fill -42 203 -14 -42 203 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill -49 201 -2 -49 207 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -49 208 -2 -49 208 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -48 201 -2 -46 207 -2 minecraft:terracotta
execute if score #zs room matches 2 run fill -48 208 -2 -46 208 -2 minecraft:red_sand
execute if score #zs room matches 2 positioned -54 202 -5 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned -42 204 -15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -55 202 -6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -50 202 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -47 202 -11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -46 202 -6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 run setblock -49 209 -2 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -48 209 -2 minecraft:dead_bush keep
return 3
