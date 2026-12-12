# 구역 건설 (normal9_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 -21 18 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 10 200 -35 13 200 -33 minecraft:sandstone
execute if score #zs room matches 2 run fill 13 200 -38 17 200 -37 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 201 -31 0 204 -28 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 210 -38 0 210 -36 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 0 210 -26 0 210 -24 minecraft:terracotta
execute if score #zs room matches 2 run fill 0 203 -39 0 206 -38 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 19 204 -36 19 204 -34 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 201 -23 19 203 -23 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 19 204 -31 19 204 -26 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 19 208 -24 19 208 -21 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 19 202 -39 19 204 -34 minecraft:terracotta
execute if score #zs room matches 2 run fill 19 208 -31 19 210 -29 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 11 204 -40 13 206 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 16 203 -40 18 204 -40 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 0 209 -40 2 209 -40 minecraft:sandstone
execute if score #zs room matches 2 run fill 6 202 -40 7 202 -40 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 11 203 -40 14 205 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 18 210 -40 18 210 -40 minecraft:sandstone
execute if score #zs room matches 2 run fill 13 204 -21 15 204 -21 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 16 209 -21 16 210 -21 minecraft:terracotta
execute if score #zs room matches 2 run fill 3 209 -21 6 209 -21 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 14 204 -21 16 206 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 2 201 -35 8 201 -35 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 -34 5 201 -34 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 -33 2 201 -33 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 -33 5 201 -27 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 -32 1 201 -26 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 -27 2 201 -25 minecraft:red_sand
execute if score #zs room matches 2 run fill 4 201 -27 4 201 -27 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 -26 3 201 -25 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 -33 4 201 -28 minecraft:sandstone
execute if score #zs room matches 2 run fill 3 202 -33 4 202 -28 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 -32 2 201 -28 minecraft:sandstone
execute if score #zs room matches 2 run fill 2 202 -32 2 202 -28 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 -27 3 201 -27 minecraft:sandstone
execute if score #zs room matches 2 run fill 3 202 -27 3 202 -27 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 -37 6 207 -37 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 5 208 -37 6 208 -37 minecraft:red_sand
execute if score #zs room matches 2 run fill 6 201 -36 6 207 -36 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 6 208 -36 6 208 -36 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 -36 5 207 -36 minecraft:terracotta
execute if score #zs room matches 2 run fill 5 208 -36 5 208 -36 minecraft:red_sand
execute if score #zs room matches 2 positioned 3 202 -26 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned 16 201 -31 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 2 positioned 1 202 -27 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned 17 201 -30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 16 201 -24 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 16 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 16 201 -33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 2 203 -29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 11 201 -29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock 5 209 -36 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 6 209 -37 minecraft:dead_bush keep
return 3
