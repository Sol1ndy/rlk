# 구역 건설 (normal20_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -11 200 -13 -7 200 -11 minecraft:sandstone
execute if score #zs room matches 2 run fill -10 200 -14 -7 200 -13 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -20 208 -15 -20 210 -12 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -20 206 -19 -20 206 -19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 210 -17 -20 210 -13 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 202 -6 -20 203 -2 minecraft:terracotta
execute if score #zs room matches 2 run fill -1 210 -18 -1 210 -18 minecraft:terracotta
execute if score #zs room matches 2 run fill -1 202 -15 -1 202 -15 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 205 -6 -1 207 -4 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -7 202 -20 -7 204 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -18 210 -20 -13 210 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -5 203 -20 -5 205 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -16 208 -20 -12 210 -20 minecraft:terracotta
execute if score #zs room matches 2 run fill -16 207 -20 -13 207 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -15 210 -1 -14 210 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -14 209 -1 -14 210 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -16 208 -1 -13 210 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -12 201 -19 -10 201 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill -6 201 -19 -4 201 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill -13 201 -18 -11 201 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 -18 -3 201 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill -13 201 -17 -12 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 -17 -3 201 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill -11 201 -15 -6 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 -14 -5 201 -12 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 -13 -4 201 -13 minecraft:red_sand
execute if score #zs room matches 2 run fill -9 201 -19 -7 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill -9 202 -19 -7 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill -10 201 -18 -10 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill -10 202 -18 -10 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill -6 201 -18 -6 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill -6 202 -18 -6 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill -11 201 -17 -11 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill -11 202 -17 -11 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 -17 -5 201 -15 minecraft:sandstone
execute if score #zs room matches 2 run fill -5 202 -17 -5 202 -15 minecraft:red_sand
execute if score #zs room matches 2 positioned -16 201 -10 run function rlk:room/prop/sd_pots
execute if score #zs room matches 2 positioned -2 201 -8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -10 201 -8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -17 201 -13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -2 201 -16 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -12 201 -10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -2 201 -2 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -7 201 -11 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -11 201 -6 run function rlk:room/prop/sd_bush
return 3
