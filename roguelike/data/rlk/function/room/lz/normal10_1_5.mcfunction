# 구역 건설 (normal10_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -19 200 -3 -18 200 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 206 -10 -20 207 -5 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -20 210 -3 -20 210 -2 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 201 -12 -20 201 -12 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 207 -20 -20 207 -17 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 201 -7 -20 203 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 206 -9 -20 207 -9 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -1 206 -10 -1 209 -5 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 206 -12 -1 208 -10 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -1 204 -16 -1 205 -11 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 209 -10 -1 210 -10 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 206 -5 -1 207 -3 minecraft:sandstone
execute if score #zs room matches 2 run fill -7 206 -20 -4 209 -20 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -6 205 -20 -6 206 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill -14 209 -20 -9 210 -20 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -2 205 -1 -1 208 -1 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -13 207 -1 -9 207 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -9 207 -1 -4 207 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -13 208 -1 -8 210 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -13 202 -1 -11 203 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -12 201 -19 -12 201 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill -11 201 -18 -11 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -14 201 -15 -12 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -6 201 -15 -4 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -15 201 -14 -15 201 -10 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 -14 -2 201 -7 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -11 -19 201 -10 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 -10 -16 201 -10 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 -6 -2 201 -6 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 -5 -4 201 -5 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -19 -19 201 -19 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 -19 -19 202 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill -15 201 -19 -13 201 -19 minecraft:sandstone
execute if score #zs room matches 2 run fill -15 202 -19 -13 202 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill -14 201 -18 -13 201 -18 minecraft:sandstone
execute if score #zs room matches 2 run fill -14 202 -18 -13 202 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill -13 201 -17 -12 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill -13 202 -17 -12 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill -14 201 -16 -14 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill -14 202 -16 -14 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill -15 201 -15 -15 201 -15 minecraft:sandstone
execute if score #zs room matches 2 run fill -15 202 -15 -15 202 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -16 201 -14 -16 201 -11 minecraft:sandstone
execute if score #zs room matches 2 run fill -16 202 -14 -16 202 -11 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -13 -19 201 -12 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 -13 -19 202 -12 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 -12 -17 201 -11 minecraft:sandstone
execute if score #zs room matches 2 run fill -18 202 -12 -17 202 -11 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 -19 -16 202 -15 minecraft:sandstone
execute if score #zs room matches 2 run fill -18 203 -19 -16 203 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -18 -19 202 -14 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 203 -18 -19 203 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill -15 201 -18 -15 202 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill -15 203 -18 -15 203 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill -14 201 -17 -14 202 -17 minecraft:sandstone
execute if score #zs room matches 2 run fill -14 203 -17 -14 203 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 -14 -17 202 -13 minecraft:sandstone
execute if score #zs room matches 2 run fill -18 203 -14 -17 203 -13 minecraft:red_sand
execute if score #zs room matches 2 positioned -5 202 -15 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned -18 202 -10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -7 201 -18 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -14 203 -16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -9 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -4 202 -13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -13 201 -12 run function rlk:room/prop/sd_bush
return 3
