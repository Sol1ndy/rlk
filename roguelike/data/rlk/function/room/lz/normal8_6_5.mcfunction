# 구역 건설 (normal8_6, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 20 -40 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -21 201 20 -21 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 20 -22 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 39 -22 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -39 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 2 run fill -39 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -24 200 25 -22 200 26 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -25 200 37 -24 200 38 minecraft:sandstone
execute if score #zs room matches 2 run fill -40 202 35 -40 202 35 minecraft:sandstone
execute if score #zs room matches 2 run fill -40 201 30 -40 201 34 minecraft:sandstone
execute if score #zs room matches 2 run fill -40 208 21 -40 208 22 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -21 209 33 -21 210 33 minecraft:sandstone
execute if score #zs room matches 2 run fill -21 208 29 -21 210 33 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -21 206 31 -21 209 35 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -26 208 20 -25 208 20 minecraft:sandstone
execute if score #zs room matches 2 run fill -21 201 20 -21 201 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -39 210 20 -35 210 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -39 205 20 -37 208 20 minecraft:terracotta
execute if score #zs room matches 2 run fill -38 209 39 -35 210 39 minecraft:sandstone
execute if score #zs room matches 2 run fill -27 206 39 -24 206 39 minecraft:sandstone
execute if score #zs room matches 2 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 2 run fill -39 201 21 -36 201 21 minecraft:red_sand
execute if score #zs room matches 2 run fill -30 201 21 -29 201 21 minecraft:red_sand
execute if score #zs room matches 2 run fill -39 201 22 -37 201 22 minecraft:red_sand
execute if score #zs room matches 2 run fill -29 201 22 -28 201 25 minecraft:red_sand
execute if score #zs room matches 2 run fill -39 201 23 -38 201 30 minecraft:red_sand
execute if score #zs room matches 2 run fill -37 201 25 -37 201 26 minecraft:red_sand
execute if score #zs room matches 2 run fill -34 201 25 -30 201 25 minecraft:red_sand
execute if score #zs room matches 2 run fill -36 201 26 -35 201 26 minecraft:red_sand
execute if score #zs room matches 2 run fill -35 201 21 -31 201 24 minecraft:sandstone
execute if score #zs room matches 2 run fill -35 202 21 -31 202 24 minecraft:red_sand
execute if score #zs room matches 2 run fill -36 201 22 -36 201 22 minecraft:sandstone
execute if score #zs room matches 2 run fill -36 202 22 -36 202 22 minecraft:red_sand
execute if score #zs room matches 2 run fill -30 201 22 -30 201 24 minecraft:sandstone
execute if score #zs room matches 2 run fill -30 202 22 -30 202 24 minecraft:red_sand
execute if score #zs room matches 2 run fill -36 201 25 -35 201 25 minecraft:sandstone
execute if score #zs room matches 2 run fill -36 202 25 -35 202 25 minecraft:red_sand
execute if score #zs room matches 2 run fill -36 201 38 -31 205 38 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -36 206 38 -31 206 38 minecraft:red_sand
execute if score #zs room matches 2 run fill -37 201 23 -37 207 24 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -37 208 23 -37 208 24 minecraft:red_sand
execute if score #zs room matches 2 run fill -36 201 24 -36 207 24 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -36 208 24 -36 208 24 minecraft:red_sand
execute if score #zs room matches 2 run fill -36 201 23 -36 207 23 minecraft:terracotta
execute if score #zs room matches 2 run fill -36 208 23 -36 208 23 minecraft:red_sand
execute if score #zs room matches 2 positioned -30 202 25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -32 203 21 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -23 201 24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -27 201 26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -33 201 33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -26 201 35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -33 201 30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock -36 207 38 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -35 207 38 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -32 207 38 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -31 207 38 minecraft:dead_bush keep
return 3
