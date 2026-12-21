# 구역 건설 (normal4_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -41 201 20 -41 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 20 -42 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 39 -42 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -59 201 21 -42 208 38 minecraft:air
execute if score #zs room matches 2 run fill -59 209 21 -42 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -48 200 26 -47 200 27 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -60 209 29 -60 210 30 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -60 201 32 -60 201 37 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -60 201 23 -60 201 28 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -60 202 23 -60 203 28 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -41 201 27 -41 201 32 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -41 210 35 -41 210 35 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -41 208 25 -41 210 27 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -46 206 20 -43 208 20 minecraft:terracotta
execute if score #zs room matches 2 run fill -55 208 20 -50 210 20 minecraft:sandstone
execute if score #zs room matches 2 run fill -41 206 20 -41 209 20 minecraft:sandstone
execute if score #zs room matches 2 run fill -50 203 20 -46 204 20 minecraft:sandstone
execute if score #zs room matches 2 run fill -58 201 20 -53 204 20 minecraft:sandstone
execute if score #zs room matches 2 run fill -54 206 20 -50 208 20 minecraft:terracotta
execute if score #zs room matches 2 run fill -45 210 39 -41 210 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -54 208 39 -50 209 39 minecraft:terracotta
execute if score #zs room matches 2 run fill -47 201 39 -44 203 39 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 20 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 20 -42 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 39 -42 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 21 -42 210 38 minecraft:air
execute if score #zs room matches 2 run fill -44 201 24 -42 201 25 minecraft:red_sand
execute if score #zs room matches 2 run fill -45 201 26 -45 201 36 minecraft:red_sand
execute if score #zs room matches 2 run fill -42 201 26 -42 201 26 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 33 -57 201 33 minecraft:red_sand
execute if score #zs room matches 2 run fill -57 201 34 -56 201 34 minecraft:red_sand
execute if score #zs room matches 2 run fill -42 201 34 -42 201 36 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 35 -55 201 35 minecraft:red_sand
execute if score #zs room matches 2 run fill -49 201 35 -46 201 35 minecraft:red_sand
execute if score #zs room matches 2 run fill -44 201 35 -43 201 36 minecraft:red_sand
execute if score #zs room matches 2 run fill -55 201 36 -55 201 38 minecraft:red_sand
execute if score #zs room matches 2 run fill -48 201 36 -46 201 36 minecraft:red_sand
execute if score #zs room matches 2 run fill -44 201 26 -43 201 34 minecraft:sandstone
execute if score #zs room matches 2 run fill -44 202 26 -43 202 34 minecraft:red_sand
execute if score #zs room matches 2 run fill -42 201 27 -42 201 33 minecraft:sandstone
execute if score #zs room matches 2 run fill -42 202 27 -42 202 33 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 34 -58 201 38 minecraft:sandstone
execute if score #zs room matches 2 run fill -59 202 34 -58 202 38 minecraft:red_sand
execute if score #zs room matches 2 run fill -57 201 35 -57 201 38 minecraft:sandstone
execute if score #zs room matches 2 run fill -57 202 35 -57 202 38 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 36 -56 201 38 minecraft:sandstone
execute if score #zs room matches 2 run fill -56 202 36 -56 202 38 minecraft:red_sand
execute if score #zs room matches 2 positioned -57 201 28 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned -56 201 31 run function rlk:room/prop/sd_pots
execute if score #zs room matches 2 positioned -46 202 36 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned -43 202 24 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned -52 201 29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -48 201 23 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -55 201 34 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -47 202 35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -45 202 36 run function rlk:room/prop/sd_dry
return 3
