# 구역 건설 (levelup3_4, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 20 -40 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -21 201 20 -21 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 20 -22 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 39 -22 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -39 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 2 run fill -39 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -29 200 30 -28 200 32 minecraft:sandstone
execute if score #zs room matches 2 run fill -29 200 30 -26 200 31 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -40 210 20 -40 210 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -40 201 21 -40 204 21 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -40 201 32 -40 201 32 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -40 204 27 -40 205 27 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -21 202 37 -21 203 37 minecraft:sandstone
execute if score #zs room matches 2 run fill -21 202 21 -21 202 22 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -21 201 26 -21 204 30 minecraft:sandstone
execute if score #zs room matches 2 run fill -21 205 32 -21 205 35 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -21 201 30 -21 202 35 minecraft:sandstone
execute if score #zs room matches 2 run fill -30 207 20 -28 207 20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -25 205 20 -23 205 20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -39 206 20 -37 206 20 minecraft:sandstone
execute if score #zs room matches 2 run fill -37 203 20 -34 204 20 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -36 205 39 -34 208 39 minecraft:terracotta
execute if score #zs room matches 2 run fill -32 202 39 -30 202 39 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -38 204 39 -38 206 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -28 204 39 -26 207 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -32 201 39 -29 203 39 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 2 run fill -25 201 30 -24 201 31 minecraft:red_sand
execute if score #zs room matches 2 run fill -23 201 31 -22 201 32 minecraft:red_sand
execute if score #zs room matches 2 run fill -25 201 32 -25 201 34 minecraft:red_sand
execute if score #zs room matches 2 run fill -22 201 33 -22 201 33 minecraft:red_sand
execute if score #zs room matches 2 run fill -31 201 35 -26 201 35 minecraft:red_sand
execute if score #zs room matches 2 run fill -31 201 36 -30 201 36 minecraft:red_sand
execute if score #zs room matches 2 run fill -24 201 32 -24 201 38 minecraft:sandstone
execute if score #zs room matches 2 run fill -24 202 32 -24 202 38 minecraft:red_sand
execute if score #zs room matches 2 run fill -23 201 33 -23 201 38 minecraft:sandstone
execute if score #zs room matches 2 run fill -23 202 33 -23 202 38 minecraft:red_sand
execute if score #zs room matches 2 run fill -22 201 34 -22 201 38 minecraft:sandstone
execute if score #zs room matches 2 run fill -22 202 34 -22 202 38 minecraft:red_sand
execute if score #zs room matches 2 run fill -25 201 35 -25 201 38 minecraft:sandstone
execute if score #zs room matches 2 run fill -25 202 35 -25 202 38 minecraft:red_sand
execute if score #zs room matches 2 run fill -29 201 36 -26 201 36 minecraft:sandstone
execute if score #zs room matches 2 run fill -29 202 36 -26 202 36 minecraft:red_sand
execute if score #zs room matches 2 run fill -26 201 37 -26 201 38 minecraft:sandstone
execute if score #zs room matches 2 run fill -26 202 37 -26 202 38 minecraft:red_sand
execute if score #zs room matches 2 run fill -31 201 37 -27 207 38 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -31 208 37 -27 208 38 minecraft:red_sand
execute if score #zs room matches 2 positioned -23 203 35 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned -23 202 31 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned -25 201 28 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 2 positioned -36 201 28 run function rlk:room/prop/sd_pots
execute if score #zs room matches 2 positioned -39 201 36 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned -34 201 28 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -31 201 22 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -32 201 30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -29 201 28 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -28 201 25 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -23 201 28 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock -30 209 37 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -28 209 37 minecraft:dead_bush keep
return 3
