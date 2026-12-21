# 구역 건설 (normal24_7, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -41 201 -40 -41 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -40 -42 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -21 -42 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -59 201 -39 -42 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -39 -42 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -51 200 -30 -48 200 -28 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -60 201 -29 -60 202 -25 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -60 210 -36 -60 210 -36 minecraft:sandstone
execute if score #zs room matches 2 run fill -60 201 -35 -60 204 -34 minecraft:terracotta
execute if score #zs room matches 2 run fill -60 209 -38 -60 210 -38 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -60 201 -40 -60 202 -39 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -41 210 -36 -41 210 -33 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -41 210 -35 -41 210 -35 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -52 205 -40 -48 206 -40 minecraft:sandstone
execute if score #zs room matches 2 run fill -45 201 -40 -41 201 -40 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -42 206 -40 -41 209 -40 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -47 205 -40 -42 205 -40 minecraft:terracotta
execute if score #zs room matches 2 run fill -58 209 -40 -56 210 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -54 201 -21 -49 203 -21 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -48 207 -21 -45 207 -21 minecraft:sandstone
execute if score #zs room matches 2 run fill -56 207 -21 -52 207 -21 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -40 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -40 -42 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -21 -42 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -39 -42 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -58 201 -39 -57 201 -39 minecraft:red_sand
execute if score #zs room matches 2 run fill -51 201 -39 -50 201 -39 minecraft:red_sand
execute if score #zs room matches 2 run fill -57 201 -38 -57 201 -37 minecraft:red_sand
execute if score #zs room matches 2 run fill -51 201 -38 -51 201 -37 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 -37 -56 201 -37 minecraft:red_sand
execute if score #zs room matches 2 run fill -52 201 -37 -52 201 -36 minecraft:red_sand
execute if score #zs room matches 2 run fill -55 201 -36 -53 201 -36 minecraft:red_sand
execute if score #zs room matches 2 run fill -54 201 -35 -54 201 -35 minecraft:red_sand
execute if score #zs room matches 2 run fill -51 201 -25 -47 201 -24 minecraft:red_sand
execute if score #zs room matches 2 run fill -46 201 -24 -42 201 -22 minecraft:red_sand
execute if score #zs room matches 2 run fill -48 201 -23 -47 201 -22 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 -39 -52 201 -38 minecraft:sandstone
execute if score #zs room matches 2 run fill -56 202 -39 -52 202 -38 minecraft:red_sand
execute if score #zs room matches 2 run fill -55 201 -37 -53 201 -37 minecraft:sandstone
execute if score #zs room matches 2 run fill -55 202 -37 -53 202 -37 minecraft:red_sand
execute if score #zs room matches 2 run fill -51 201 -23 -49 206 -22 minecraft:terracotta
execute if score #zs room matches 2 run fill -51 207 -23 -49 207 -22 minecraft:red_sand
execute if score #zs room matches 2 run fill -57 201 -36 -56 207 -35 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -57 208 -36 -56 208 -35 minecraft:red_sand
execute if score #zs room matches 2 positioned -57 201 -26 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned -44 201 -26 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -59 201 -37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -52 202 -37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -46 201 -27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -58 201 -25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -58 201 -36 run function rlk:room/prop/sd_bush
return 3
