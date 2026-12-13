# 구역 건설 (boss5_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -18 200 17 -17 200 18 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -11 200 3 -8 200 4 minecraft:sandstone
execute if score #zs room matches 2 run fill -7 200 8 -5 200 9 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 202 9 -20 203 13 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 204 14 -20 204 14 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 208 8 -20 208 12 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -1 208 5 -1 208 8 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 210 17 -1 210 19 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -1 209 7 -1 210 9 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 206 4 -1 209 7 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -1 203 2 -1 205 3 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -14 203 0 -9 204 0 minecraft:sandstone
execute if score #zs room matches 2 run fill -15 203 0 -14 206 0 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -6 209 0 -6 210 0 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -18 204 19 -17 205 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -16 201 19 -13 203 19 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -8 202 19 -3 203 19 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -4 201 11 -2 201 12 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 12 -5 201 14 minecraft:red_sand
execute if score #zs room matches 2 run fill -7 201 15 -6 201 16 minecraft:red_sand
execute if score #zs room matches 2 run fill -6 201 17 -5 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 18 -2 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 13 -2 201 17 minecraft:sandstone
execute if score #zs room matches 2 run fill -4 202 13 -2 202 17 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 15 -5 201 16 minecraft:sandstone
execute if score #zs room matches 2 run fill -5 202 15 -5 202 16 minecraft:red_sand
execute if score #zs room matches 2 run fill -3 201 3 -2 205 5 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -3 206 3 -2 206 5 minecraft:red_sand
execute if score #zs room matches 2 run fill -3 201 6 -2 205 7 minecraft:terracotta
execute if score #zs room matches 2 run fill -3 206 6 -2 206 7 minecraft:red_sand
execute if score #zs room matches 2 positioned -10 201 18 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -7 201 13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -17 201 13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -12 201 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -18 201 17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -14 201 14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -16 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -5 201 2 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -7 201 10 run function rlk:room/prop/sd_dry
return 3
