# 구역 건설 (normal29_3, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -24 200 -34 -22 200 -33 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -24 200 -31 -23 200 -29 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -30 200 -26 -28 200 -23 minecraft:sand
execute if score #zs room matches 2 run fill -40 207 -34 -40 208 -31 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -40 209 -36 -40 210 -34 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -40 202 -24 -40 202 -23 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -21 202 -33 -21 203 -31 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -21 204 -35 -21 204 -31 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -21 201 -23 -21 202 -23 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -21 208 -30 -21 208 -30 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -33 210 -40 -28 210 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -23 203 -40 -21 206 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -32 201 -40 -30 204 -40 minecraft:sandstone
execute if score #zs room matches 2 run fill -34 202 -40 -31 205 -40 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -30 208 -21 -27 208 -21 minecraft:terracotta
execute if score #zs room matches 2 run fill -27 202 -21 -24 204 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -26 209 -21 -22 209 -21 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -34 201 -21 -29 201 -21 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -32 209 -21 -28 209 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -36 201 -34 -35 201 -33 minecraft:red_sand
execute if score #zs room matches 2 run fill -38 201 -33 -37 201 -33 minecraft:red_sand
execute if score #zs room matches 2 run fill -39 201 -32 -38 201 -32 minecraft:red_sand
execute if score #zs room matches 2 run fill -35 201 -32 -35 201 -27 minecraft:red_sand
execute if score #zs room matches 2 run fill -39 201 -31 -39 201 -30 minecraft:red_sand
execute if score #zs room matches 2 run fill -36 201 -27 -36 201 -27 minecraft:red_sand
execute if score #zs room matches 2 run fill -38 201 -26 -37 201 -25 minecraft:red_sand
execute if score #zs room matches 2 run fill -37 201 -32 -36 201 -31 minecraft:sandstone
execute if score #zs room matches 2 run fill -37 202 -32 -36 202 -31 minecraft:red_sand
execute if score #zs room matches 2 run fill -38 201 -31 -38 201 -27 minecraft:sandstone
execute if score #zs room matches 2 run fill -38 202 -31 -38 202 -27 minecraft:red_sand
execute if score #zs room matches 2 run fill -36 201 -30 -36 201 -28 minecraft:sandstone
execute if score #zs room matches 2 run fill -36 202 -30 -36 202 -28 minecraft:red_sand
execute if score #zs room matches 2 run fill -39 201 -29 -39 201 -29 minecraft:sandstone
execute if score #zs room matches 2 run fill -39 202 -29 -39 202 -29 minecraft:red_sand
execute if score #zs room matches 2 run fill -37 201 -27 -37 201 -27 minecraft:sandstone
execute if score #zs room matches 2 run fill -37 202 -27 -37 202 -27 minecraft:red_sand
execute if score #zs room matches 2 run fill -37 201 -30 -37 202 -28 minecraft:sandstone
execute if score #zs room matches 2 run fill -37 203 -30 -37 203 -28 minecraft:red_sand
execute if score #zs room matches 2 run fill -39 201 -26 -39 206 -24 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -39 207 -26 -39 207 -24 minecraft:red_sand
execute if score #zs room matches 2 run fill -39 201 -28 -39 206 -27 minecraft:terracotta
execute if score #zs room matches 2 run fill -39 207 -28 -39 207 -27 minecraft:red_sand
execute if score #zs room matches 2 positioned -35 202 -33 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -23 201 -35 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned -22 201 -29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -36 201 -26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -24 201 -31 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -23 201 -28 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -30 201 -24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -30 201 -25 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -30 201 -23 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock -39 208 -24 minecraft:dead_bush keep
return 3
