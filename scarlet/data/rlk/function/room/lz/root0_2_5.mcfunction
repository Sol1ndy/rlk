# 구역 건설 (root0_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -27 200 -7 -25 200 -5 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -40 201 -12 -40 203 -12 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -40 205 -11 -40 207 -7 minecraft:sandstone
execute if score #zs room matches 2 run fill -40 203 -13 -40 205 -13 minecraft:sandstone
execute if score #zs room matches 2 run fill -40 206 -18 -40 206 -15 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -40 201 -11 -40 203 -8 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -21 202 -11 -21 202 -10 minecraft:sandstone
execute if score #zs room matches 2 run fill -21 201 -16 -21 204 -11 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -33 208 -20 -29 210 -20 minecraft:terracotta
execute if score #zs room matches 2 run fill -40 205 -20 -37 206 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -30 204 -1 -26 207 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -33 204 -1 -28 207 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -39 209 -1 -37 209 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -36 201 -19 -34 201 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill -35 201 -18 -34 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -33 201 -17 -33 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -37 201 -14 -35 201 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill -38 201 -13 -38 201 -7 minecraft:red_sand
execute if score #zs room matches 2 run fill -37 201 -6 -35 201 -6 minecraft:red_sand
execute if score #zs room matches 2 run fill -35 201 -5 -33 201 -5 minecraft:red_sand
execute if score #zs room matches 2 run fill -39 201 -4 -35 201 -4 minecraft:red_sand
execute if score #zs room matches 2 run fill -39 201 -3 -37 201 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill -39 201 -19 -37 201 -15 minecraft:sandstone
execute if score #zs room matches 2 run fill -39 202 -19 -37 202 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -36 201 -18 -36 201 -15 minecraft:sandstone
execute if score #zs room matches 2 run fill -36 202 -18 -36 202 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -39 201 -14 -38 201 -14 minecraft:sandstone
execute if score #zs room matches 2 run fill -39 202 -14 -38 202 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill -39 201 -13 -39 201 -5 minecraft:sandstone
execute if score #zs room matches 2 run fill -39 202 -13 -39 202 -5 minecraft:red_sand
execute if score #zs room matches 2 run fill -38 201 -6 -38 201 -5 minecraft:sandstone
execute if score #zs room matches 2 run fill -38 202 -6 -38 202 -5 minecraft:red_sand
execute if score #zs room matches 2 run fill -37 201 -5 -36 201 -5 minecraft:sandstone
execute if score #zs room matches 2 run fill -37 202 -5 -36 202 -5 minecraft:red_sand
execute if score #zs room matches 2 run fill -28 201 -19 -28 206 -19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -28 207 -19 -28 207 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill -27 201 -19 -25 206 -19 minecraft:terracotta
execute if score #zs room matches 2 run fill -27 207 -19 -25 207 -19 minecraft:red_sand
execute if score #zs room matches 2 positioned -31 201 -2 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -32 201 -10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -28 201 -15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -27 201 -6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -27 201 -6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -22 201 -7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -34 201 -7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock -26 208 -19 minecraft:dead_bush keep
return 3
