# 구역 건설 (normal13_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -8 200 -18 -4 200 -15 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -14 200 -14 -13 200 -11 minecraft:sandstone
execute if score #zs room matches 2 run fill -9 200 -9 -8 200 -6 minecraft:sand
execute if score #zs room matches 2 run fill -20 207 -18 -20 208 -14 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -20 208 -7 -20 209 -6 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 209 -12 -20 210 -7 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 202 -5 -20 205 -3 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 209 -6 -20 210 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 209 -12 -20 210 -12 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -1 201 -11 -1 201 -7 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -1 207 -9 -1 208 -6 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -1 203 -12 -1 203 -12 minecraft:terracotta
execute if score #zs room matches 2 run fill -9 205 -20 -8 205 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -11 203 -20 -8 205 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -15 210 -20 -11 210 -20 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -19 202 -20 -15 202 -20 minecraft:terracotta
execute if score #zs room matches 2 run fill -17 207 -1 -14 207 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -8 206 -1 -7 209 -1 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -17 205 -1 -16 207 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -9 201 -1 -9 202 -1 minecraft:terracotta
execute if score #zs room matches 2 run fill -16 204 -1 -16 204 -1 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -10 -16 201 -10 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -9 -18 201 -9 minecraft:red_sand
execute if score #zs room matches 2 run fill -15 201 -9 -15 201 -6 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -8 -19 201 -8 minecraft:red_sand
execute if score #zs room matches 2 run fill -14 201 -5 -13 201 -5 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -4 -19 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -15 201 -4 -14 201 -4 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 -3 -15 201 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 -2 -16 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 -8 -18 201 -4 minecraft:sandstone
execute if score #zs room matches 2 run fill -18 202 -8 -18 202 -4 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -7 -19 201 -5 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 -7 -19 202 -5 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -7 -16 201 -4 minecraft:sandstone
execute if score #zs room matches 2 run fill -17 202 -7 -16 202 -4 minecraft:red_sand
execute if score #zs room matches 2 run fill -15 201 -5 -15 201 -5 minecraft:sandstone
execute if score #zs room matches 2 run fill -15 202 -5 -15 202 -5 minecraft:red_sand
execute if score #zs room matches 2 run fill -11 201 -2 -8 206 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -11 207 -2 -8 207 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -9 -16 207 -9 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -17 208 -9 -16 208 -9 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -8 -16 207 -8 minecraft:terracotta
execute if score #zs room matches 2 run fill -17 208 -8 -16 208 -8 minecraft:red_sand
execute if score #zs room matches 2 positioned -8 201 -5 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 2 positioned -5 201 -11 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 2 positioned -3 201 -9 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned -3 201 -13 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned -11 201 -14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -2 201 -14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -14 201 -8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -5 201 -6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -11 201 -5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -4 201 -14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock -11 208 -2 minecraft:dead_bush keep
return 3
