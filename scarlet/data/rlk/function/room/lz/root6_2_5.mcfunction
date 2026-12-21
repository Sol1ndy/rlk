# 구역 건설 (root6_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 -25 -12 200 -22 minecraft:sand
execute if score #zs room matches 2 run fill -19 200 -39 -17 200 -37 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -20 207 -38 -20 207 -38 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 205 -30 -20 205 -26 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -20 208 -26 -20 210 -22 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 206 -37 -20 206 -33 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 210 -27 -20 210 -24 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -1 208 -39 -1 209 -34 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 207 -28 -1 208 -28 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 201 -25 -1 202 -22 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -1 201 -36 -1 202 -36 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -4 201 -40 -3 203 -40 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -2 208 -40 -1 208 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -2 202 -21 -2 204 -21 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 209 -21 -20 210 -21 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -12 206 -21 -8 206 -21 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -5 210 -21 -2 210 -21 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -10 201 -39 -9 201 -39 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 -39 -4 201 -39 minecraft:red_sand
execute if score #zs room matches 2 run fill -10 201 -38 -10 201 -38 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 -38 -3 201 -38 minecraft:red_sand
execute if score #zs room matches 2 run fill -11 201 -37 -11 201 -35 minecraft:red_sand
execute if score #zs room matches 2 run fill -3 201 -37 -3 201 -34 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 -36 -18 201 -35 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -35 -19 201 -35 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -35 -15 201 -34 minecraft:red_sand
execute if score #zs room matches 2 run fill -10 201 -35 -6 201 -35 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 -34 -4 201 -34 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 -33 -18 201 -26 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -27 -19 201 -27 minecraft:red_sand
execute if score #zs room matches 2 run fill -8 201 -39 -6 201 -36 minecraft:sandstone
execute if score #zs room matches 2 run fill -8 202 -39 -6 202 -36 minecraft:red_sand
execute if score #zs room matches 2 run fill -9 201 -38 -9 201 -36 minecraft:sandstone
execute if score #zs room matches 2 run fill -9 202 -38 -9 202 -36 minecraft:red_sand
execute if score #zs room matches 2 run fill -5 201 -38 -5 201 -35 minecraft:sandstone
execute if score #zs room matches 2 run fill -5 202 -38 -5 202 -35 minecraft:red_sand
execute if score #zs room matches 2 run fill -10 201 -37 -10 201 -36 minecraft:sandstone
execute if score #zs room matches 2 run fill -10 202 -37 -10 202 -36 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 -37 -4 201 -35 minecraft:sandstone
execute if score #zs room matches 2 run fill -4 202 -37 -4 202 -35 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -34 -18 201 -34 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 -34 -18 202 -34 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -33 -19 201 -28 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 -33 -19 202 -28 minecraft:red_sand
execute if score #zs room matches 2 run fill -13 201 -39 -11 206 -39 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -13 207 -39 -11 207 -39 minecraft:red_sand
execute if score #zs room matches 2 run fill -13 201 -38 -13 206 -38 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -13 207 -38 -13 207 -38 minecraft:red_sand
execute if score #zs room matches 2 run fill -12 201 -38 -11 206 -38 minecraft:terracotta
execute if score #zs room matches 2 run fill -12 207 -38 -11 207 -38 minecraft:red_sand
execute if score #zs room matches 2 positioned -6 203 -37 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned -17 201 -24 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -18 202 -26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -6 201 -30 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -5 201 -23 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -6 201 -29 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -17 201 -39 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -17 201 -33 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -15 201 -32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -3 201 -32 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 run setblock -13 208 -39 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -12 208 -39 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -12 208 -38 minecraft:dead_bush keep
return 3
