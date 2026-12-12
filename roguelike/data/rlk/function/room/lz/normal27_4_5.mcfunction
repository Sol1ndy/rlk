# 구역 건설 (normal27_4, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 39 201 -40 39 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -40 38 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -21 38 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 -39 38 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -39 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 21 200 -39 24 200 -36 minecraft:sandstone
execute if score #zs room matches 2 run fill 32 200 -25 36 200 -23 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 20 201 -28 20 202 -24 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 20 204 -32 20 206 -30 minecraft:sandstone
execute if score #zs room matches 2 run fill 20 209 -36 20 210 -34 minecraft:sandstone
execute if score #zs room matches 2 run fill 20 202 -39 20 205 -37 minecraft:terracotta
execute if score #zs room matches 2 run fill 20 209 -29 20 209 -25 minecraft:terracotta
execute if score #zs room matches 2 run fill 20 203 -24 20 205 -23 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 39 202 -32 39 205 -32 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 39 203 -23 39 206 -22 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 39 205 -27 39 206 -24 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 39 202 -35 39 204 -33 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 39 209 -30 39 210 -29 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 39 201 -31 39 203 -27 minecraft:sandstone
execute if score #zs room matches 2 run fill 20 209 -40 23 210 -40 minecraft:sandstone
execute if score #zs room matches 2 run fill 25 201 -40 29 203 -40 minecraft:sandstone
execute if score #zs room matches 2 run fill 26 206 -40 27 206 -40 minecraft:sandstone
execute if score #zs room matches 2 run fill 38 208 -21 38 210 -21 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 36 209 -21 39 210 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 37 205 -21 38 205 -21 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 29 203 -21 29 204 -21 minecraft:terracotta
execute if score #zs room matches 2 run fill 28 208 -21 31 210 -21 minecraft:terracotta
execute if score #zs room matches 2 run fill 20 204 -21 22 206 -21 minecraft:sandstone
execute if score #zs room matches 2 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -39 38 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 25 201 -39 27 201 -39 minecraft:red_sand
execute if score #zs room matches 2 run fill 34 201 -39 34 201 -39 minecraft:red_sand
execute if score #zs room matches 2 run fill 26 201 -38 27 201 -36 minecraft:red_sand
execute if score #zs room matches 2 run fill 33 201 -38 33 201 -35 minecraft:red_sand
execute if score #zs room matches 2 run fill 28 201 -36 28 201 -35 minecraft:red_sand
execute if score #zs room matches 2 run fill 27 201 -35 27 201 -35 minecraft:red_sand
execute if score #zs room matches 2 run fill 29 201 -35 32 201 -35 minecraft:red_sand
execute if score #zs room matches 2 run fill 28 201 -39 33 201 -39 minecraft:sandstone
execute if score #zs room matches 2 run fill 28 202 -39 33 202 -39 minecraft:red_sand
execute if score #zs room matches 2 run fill 28 201 -38 32 201 -37 minecraft:sandstone
execute if score #zs room matches 2 run fill 28 202 -38 32 202 -37 minecraft:red_sand
execute if score #zs room matches 2 run fill 29 201 -36 32 201 -36 minecraft:sandstone
execute if score #zs room matches 2 run fill 29 202 -36 32 202 -36 minecraft:red_sand
execute if score #zs room matches 2 positioned 26 201 -25 run function rlk:room/prop/sd_pots
execute if score #zs room matches 2 positioned 31 201 -25 run function rlk:room/prop/sd_palm
execute if score #zs room matches 2 positioned 33 201 -22 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 2 positioned 26 201 -35 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned 28 201 -30 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 29 201 -33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 30 201 -30 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 29 201 -32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 22 201 -23 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 34 201 -33 run function rlk:room/prop/sd_bush
return 3
