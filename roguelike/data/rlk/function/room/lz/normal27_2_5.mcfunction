# 구역 건설 (normal27_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -21 18 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 15 200 -29 16 200 -27 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 7 200 -39 8 200 -37 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 11 200 -38 14 200 -35 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 208 -37 0 209 -35 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 0 206 -28 0 208 -28 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 0 206 -37 0 206 -37 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 0 208 -38 0 209 -34 minecraft:terracotta
execute if score #zs room matches 2 run fill 0 204 -29 0 206 -27 minecraft:terracotta
execute if score #zs room matches 2 run fill 0 207 -30 0 210 -25 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 19 201 -27 19 201 -25 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 19 202 -40 19 203 -36 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 19 206 -27 19 206 -22 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 19 202 -30 19 204 -26 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 19 209 -35 19 209 -31 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 4 209 -40 6 210 -40 minecraft:terracotta
execute if score #zs room matches 2 run fill 2 205 -40 7 206 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 18 210 -40 19 210 -40 minecraft:sandstone
execute if score #zs room matches 2 run fill 4 205 -40 8 208 -40 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 5 208 -40 10 210 -40 minecraft:sandstone
execute if score #zs room matches 2 run fill 12 206 -21 15 206 -21 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 11 204 -21 11 207 -21 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 13 205 -21 14 207 -21 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 0 201 -21 3 201 -21 minecraft:sandstone
execute if score #zs room matches 2 run fill 5 210 -21 9 210 -21 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 2 201 -30 2 201 -29 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 -29 1 201 -29 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 -29 4 201 -29 minecraft:red_sand
execute if score #zs room matches 2 run fill 4 201 -28 5 201 -27 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 -26 3 201 -23 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 -23 2 201 -22 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 -28 3 201 -28 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 202 -28 3 202 -28 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 -27 3 201 -27 minecraft:sandstone
execute if score #zs room matches 2 run fill 2 202 -27 3 202 -27 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 -26 2 201 -24 minecraft:sandstone
execute if score #zs room matches 2 run fill 2 202 -26 2 202 -24 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 -31 4 206 -30 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 3 207 -31 4 207 -30 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 -27 1 207 -23 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 1 208 -27 1 208 -23 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 -22 1 207 -22 minecraft:terracotta
execute if score #zs room matches 2 run fill 1 208 -22 1 208 -22 minecraft:red_sand
execute if score #zs room matches 2 positioned 5 202 -27 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned 1 201 -37 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 2 positioned 11 201 -39 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 11 201 -31 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 15 201 -29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 15 201 -24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 17 201 -22 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock 1 209 -26 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 1 209 -25 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 1 209 -23 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 4 208 -30 minecraft:dead_bush keep
return 3
