# 구역 건설 (normal4_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -14 200 7 -12 200 9 minecraft:sand
execute if score #zs room matches 2 run fill -8 200 10 -6 200 12 minecraft:sand
execute if score #zs room matches 2 run fill -20 202 12 -20 202 17 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 202 2 -20 202 4 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -20 208 5 -20 208 9 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 205 2 -20 208 5 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -20 204 8 -20 206 13 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 202 17 -1 204 17 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 210 5 -1 210 5 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -1 210 5 -1 210 9 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -1 206 14 -1 207 16 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 206 7 -1 207 11 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -14 204 0 -13 207 0 minecraft:sandstone
execute if score #zs room matches 2 run fill -15 202 0 -13 204 0 minecraft:sandstone
execute if score #zs room matches 2 run fill -4 209 0 -1 210 0 minecraft:sandstone
execute if score #zs room matches 2 run fill -2 208 0 -1 208 0 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -20 204 19 -16 207 19 minecraft:sandstone
execute if score #zs room matches 2 run fill -13 204 19 -9 207 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -6 205 19 -2 206 19 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -4 204 19 -2 205 19 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -8 201 1 -7 201 1 minecraft:red_sand
execute if score #zs room matches 2 run fill -7 201 2 -7 201 5 minecraft:red_sand
execute if score #zs room matches 2 run fill -6 201 3 -6 201 5 minecraft:red_sand
execute if score #zs room matches 2 run fill -2 201 3 -2 201 12 minecraft:red_sand
execute if score #zs room matches 2 run fill -8 201 4 -8 201 5 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 4 -3 201 11 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 12 -3 201 12 minecraft:red_sand
execute if score #zs room matches 2 run fill -6 201 1 -2 201 2 minecraft:sandstone
execute if score #zs room matches 2 run fill -6 202 1 -2 202 2 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 3 -3 201 3 minecraft:sandstone
execute if score #zs room matches 2 run fill -5 202 3 -3 202 3 minecraft:red_sand
execute if score #zs room matches 2 positioned -9 201 16 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -15 201 3 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -13 201 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -6 202 5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -11 201 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -11 201 13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -19 201 5 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -17 201 1 run function rlk:room/prop/sd_bush
return 3
