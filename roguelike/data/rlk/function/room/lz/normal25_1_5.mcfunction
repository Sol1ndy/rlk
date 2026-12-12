# 구역 건설 (normal25_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 203 9 -20 203 10 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 207 3 -20 210 7 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 207 14 -20 210 18 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 202 1 -20 202 3 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 205 12 -1 205 13 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -1 207 17 -1 207 18 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -1 207 17 -1 207 18 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 204 9 -1 206 12 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -1 203 4 -1 204 4 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 205 0 -17 208 0 minecraft:sandstone
execute if score #zs room matches 2 run fill -8 201 0 -8 204 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -13 207 0 -8 207 0 minecraft:sandstone
execute if score #zs room matches 2 run fill -15 202 19 -12 204 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -9 207 19 -5 209 19 minecraft:sandstone
execute if score #zs room matches 2 run fill -10 207 19 -9 209 19 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -4 205 19 -2 205 19 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -13 201 15 -7 201 15 minecraft:red_sand
execute if score #zs room matches 2 run fill -13 201 16 -13 201 16 minecraft:red_sand
execute if score #zs room matches 2 run fill -8 201 16 -7 201 16 minecraft:red_sand
execute if score #zs room matches 2 run fill -14 201 17 -14 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -9 201 17 -8 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -16 201 18 -15 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -10 201 18 -10 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -12 201 16 -9 201 16 minecraft:sandstone
execute if score #zs room matches 2 run fill -12 202 16 -9 202 16 minecraft:red_sand
execute if score #zs room matches 2 run fill -13 201 17 -10 201 17 minecraft:sandstone
execute if score #zs room matches 2 run fill -13 202 17 -10 202 17 minecraft:red_sand
execute if score #zs room matches 2 run fill -13 201 18 -11 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill -13 202 18 -11 202 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -9 201 3 -8 207 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -9 208 3 -8 208 4 minecraft:red_sand
execute if score #zs room matches 2 positioned -15 201 15 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -19 201 1 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -9 201 9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -7 201 12 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -5 201 11 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -16 201 17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -16 201 11 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -3 201 13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -2 201 16 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -6 201 2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock -9 209 3 minecraft:dead_bush keep
return 3
