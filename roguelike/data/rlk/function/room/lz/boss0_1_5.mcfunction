# 구역 건설 (boss0_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 7 -10 200 10 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -9 200 4 -8 200 5 minecraft:sandstone
execute if score #zs room matches 2 run fill -8 200 2 -4 200 5 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 204 14 -20 205 17 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 204 12 -20 207 15 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 205 2 -20 207 4 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -20 202 9 -20 203 14 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -20 202 10 -20 203 14 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -20 203 14 -20 206 14 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -1 201 4 -1 202 5 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 210 11 -1 210 13 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 206 0 -1 209 3 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 205 9 -1 205 13 minecraft:terracotta
execute if score #zs room matches 2 run fill -19 206 0 -17 209 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -15 203 0 -12 203 0 minecraft:sandstone
execute if score #zs room matches 2 run fill -7 203 0 -5 204 0 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -14 201 0 -12 202 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -19 202 19 -14 202 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 208 19 -20 208 19 minecraft:sandstone
execute if score #zs room matches 2 run fill -17 209 19 -13 209 19 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -13 206 19 -10 206 19 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -15 201 11 -15 201 14 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 12 -16 201 13 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 14 -17 201 15 minecraft:red_sand
execute if score #zs room matches 2 run fill -14 201 15 -7 201 15 minecraft:red_sand
execute if score #zs room matches 2 run fill -8 201 16 -7 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -16 201 14 -16 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill -16 202 14 -16 202 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -15 201 15 -15 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill -15 202 15 -15 202 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 16 -17 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill -17 202 16 -17 202 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -14 201 16 -9 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill -14 202 16 -9 202 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 7 -16 205 8 minecraft:terracotta
execute if score #zs room matches 2 run fill -17 206 7 -16 206 8 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 13 -18 206 13 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -19 207 13 -18 207 13 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 14 -19 206 18 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -19 207 14 -19 207 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 18 -18 206 18 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -18 207 18 -18 207 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 14 -18 206 17 minecraft:terracotta
execute if score #zs room matches 2 run fill -18 207 14 -18 207 17 minecraft:red_sand
execute if score #zs room matches 2 positioned -5 201 11 run function rlk:room/prop/sd_pots
execute if score #zs room matches 2 positioned -13 202 15 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned -9 201 5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -2 201 14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -8 201 8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -8 201 11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -19 201 5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -14 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -14 201 7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 run setblock -19 208 14 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -19 208 17 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -18 208 13 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -18 208 17 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -17 207 7 minecraft:dead_bush keep
return 3
