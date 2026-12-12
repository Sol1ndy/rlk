# 구역 건설 (levelup1_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 26 200 2 27 200 3 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 25 200 5 29 200 7 minecraft:sandstone
execute if score #zs room matches 2 run fill 21 200 12 25 200 13 minecraft:sand
execute if score #zs room matches 2 run fill 20 205 8 20 206 10 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 20 208 10 20 210 13 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 20 209 4 20 209 6 minecraft:sandstone
execute if score #zs room matches 2 run fill 20 203 6 20 203 7 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 20 201 14 20 203 18 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 39 204 6 39 206 11 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 39 203 12 39 203 13 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 39 209 14 39 210 19 minecraft:sandstone
execute if score #zs room matches 2 run fill 22 206 0 26 207 0 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 32 206 0 34 208 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 33 210 0 38 210 0 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 29 208 0 33 210 0 minecraft:terracotta
execute if score #zs room matches 2 run fill 23 203 19 27 205 19 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 23 203 19 25 204 19 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 32 209 19 34 210 19 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 35 201 6 38 201 6 minecraft:red_sand
execute if score #zs room matches 2 run fill 35 201 7 35 201 14 minecraft:red_sand
execute if score #zs room matches 2 run fill 37 201 7 38 201 7 minecraft:red_sand
execute if score #zs room matches 2 run fill 37 201 13 38 201 14 minecraft:red_sand
execute if score #zs room matches 2 run fill 36 201 14 36 201 14 minecraft:red_sand
execute if score #zs room matches 2 run fill 36 201 7 36 201 13 minecraft:sandstone
execute if score #zs room matches 2 run fill 36 202 7 36 202 13 minecraft:red_sand
execute if score #zs room matches 2 run fill 37 201 8 38 201 12 minecraft:sandstone
execute if score #zs room matches 2 run fill 37 202 8 38 202 12 minecraft:red_sand
execute if score #zs room matches 2 positioned 23 201 3 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned 35 202 6 run function rlk:room/prop/sd_pots
execute if score #zs room matches 2 positioned 30 201 10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 28 201 5 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 23 201 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 33 201 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 26 201 4 run function rlk:room/prop/sd_dry
return 3
