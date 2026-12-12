# 구역 건설 (normal19_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 -5 -9 200 -2 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -9 200 -12 -5 200 -10 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -20 207 -10 -20 210 -8 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 205 -10 -20 205 -9 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 203 -6 -20 206 -5 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 203 -17 -20 206 -12 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -20 205 -8 -20 205 -7 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 207 -13 -1 209 -11 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -1 209 -11 -1 209 -8 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 202 -5 -1 205 -5 minecraft:terracotta
execute if score #zs room matches 2 run fill -10 203 -20 -8 205 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -12 209 -20 -10 210 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill -15 205 -20 -10 208 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -9 206 -1 -8 209 -1 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -14 207 -1 -13 210 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -8 203 -1 -6 206 -1 minecraft:terracotta
execute if score #zs room matches 2 run fill -8 204 -1 -7 207 -1 minecraft:terracotta
execute if score #zs room matches 2 run fill -14 201 -1 -12 203 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -8 201 -19 -2 201 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill -7 201 -17 -2 201 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill -6 201 -15 -2 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 -14 -2 201 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill -3 201 -13 -2 201 -13 minecraft:red_sand
execute if score #zs room matches 2 run fill -3 201 -10 -2 201 -10 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 -9 -4 201 -9 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 -8 -5 201 -7 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 -6 -4 201 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill -3 201 -2 -2 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -3 201 -9 -2 201 -9 minecraft:sandstone
execute if score #zs room matches 2 run fill -3 202 -9 -2 202 -9 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 -8 -3 201 -8 minecraft:sandstone
execute if score #zs room matches 2 run fill -4 202 -8 -3 202 -8 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 -7 -4 201 -7 minecraft:sandstone
execute if score #zs room matches 2 run fill -4 202 -7 -4 202 -7 minecraft:red_sand
execute if score #zs room matches 2 run fill -3 201 -6 -3 201 -3 minecraft:sandstone
execute if score #zs room matches 2 run fill -3 202 -6 -3 202 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill -2 201 -3 -2 201 -3 minecraft:sandstone
execute if score #zs room matches 2 run fill -2 202 -3 -2 202 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill -2 201 -8 -2 202 -4 minecraft:sandstone
execute if score #zs room matches 2 run fill -2 203 -8 -2 203 -4 minecraft:red_sand
execute if score #zs room matches 2 run fill -3 201 -7 -3 202 -7 minecraft:sandstone
execute if score #zs room matches 2 run fill -3 203 -7 -3 203 -7 minecraft:red_sand
execute if score #zs room matches 2 positioned -5 202 -16 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned -10 201 -19 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned -4 202 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -18 201 -8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -11 201 -14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -7 201 -15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -3 202 -13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -4 202 -3 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -17 201 -9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -11 201 -9 run function rlk:room/prop/sd_bush
return 3
