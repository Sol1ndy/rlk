# 구역 건설 (first4_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 207 8 -20 208 13 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 208 6 -20 209 9 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -20 205 5 -20 207 5 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -20 202 13 -20 203 13 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 204 7 -20 207 11 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 208 1 -1 208 4 minecraft:terracotta
execute if score #zs room matches 2 run fill -1 206 11 -1 209 16 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 207 11 -1 210 15 minecraft:terracotta
execute if score #zs room matches 2 run fill -5 209 0 -1 209 0 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -8 203 0 -7 205 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -15 209 0 -12 210 0 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -7 209 19 -5 210 19 minecraft:terracotta
execute if score #zs room matches 2 run fill -17 205 19 -13 206 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -13 206 19 -11 206 19 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -9 202 19 -5 202 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -7 209 19 -7 210 19 minecraft:sandstone
execute if score #zs room matches 2 run fill -5 209 19 -1 210 19 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -12 201 1 -8 201 1 minecraft:red_sand
execute if score #zs room matches 2 run fill -9 201 2 -7 201 2 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 3 -15 201 3 minecraft:red_sand
execute if score #zs room matches 2 run fill -8 201 3 -7 201 5 minecraft:red_sand
execute if score #zs room matches 2 run fill -14 201 4 -14 201 5 minecraft:red_sand
execute if score #zs room matches 2 run fill -13 201 5 -9 201 5 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 1 -13 201 2 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 1 -13 202 2 minecraft:red_sand
execute if score #zs room matches 2 run fill -12 201 2 -10 201 4 minecraft:sandstone
execute if score #zs room matches 2 run fill -12 202 2 -10 202 4 minecraft:red_sand
execute if score #zs room matches 2 run fill -14 201 3 -13 201 3 minecraft:sandstone
execute if score #zs room matches 2 run fill -14 202 3 -13 202 3 minecraft:red_sand
execute if score #zs room matches 2 run fill -9 201 3 -9 201 4 minecraft:sandstone
execute if score #zs room matches 2 run fill -9 202 3 -9 202 4 minecraft:red_sand
execute if score #zs room matches 2 run fill -13 201 4 -13 201 4 minecraft:sandstone
execute if score #zs room matches 2 run fill -13 202 4 -13 202 4 minecraft:red_sand
execute if score #zs room matches 2 positioned -9 201 16 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 2 positioned -19 201 4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -5 201 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -12 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -6 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -18 201 16 run function rlk:room/prop/sd_dry
return 3
