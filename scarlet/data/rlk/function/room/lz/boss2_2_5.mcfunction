# 구역 건설 (boss2_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 0 39 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 1 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:red_sand
execute if score #zs room matches 2 run fill 20 201 20 20 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 39 39 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 20 39 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 20 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:red_sand
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 40 201 1 58 208 19 minecraft:air
execute if score #zs room matches 3 run fill 40 209 1 58 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 20 59 200 39 minecraft:red_sand
execute if score #zs room matches 4 run fill 59 201 20 59 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 40 201 39 58 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 40 201 20 58 208 38 minecraft:air
execute if score #zs room matches 4 run fill 40 209 20 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 56 200 35 58 200 38 minecraft:sandstone
execute if score #zs room matches 5 run fill 35 200 13 37 200 16 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 43 200 25 44 200 28 minecraft:sand
execute if score #zs room matches 5 run fill 30 200 21 34 200 22 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 31 200 7 34 200 8 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 48 200 31 50 200 33 minecraft:sandstone
execute if score #zs room matches 5 run fill 30 200 32 34 200 33 minecraft:sand
execute if score #zs room matches 5 run fill 36 200 9 40 200 11 minecraft:sand
execute if score #zs room matches 5 run fill 30 200 18 32 200 21 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 24 200 15 28 200 18 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 25 200 7 28 200 10 minecraft:sandstone
execute if score #zs room matches 5 run fill 34 200 17 37 200 20 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 48 200 5 51 200 7 minecraft:sandstone
execute if score #zs room matches 5 run fill 23 200 25 25 200 27 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 23 200 9 27 200 10 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill 20 207 8 20 207 10 minecraft:sandstone
execute if score #zs room matches 5 run fill 20 203 0 20 206 5 minecraft:terracotta
execute if score #zs room matches 5 run fill 20 201 11 20 201 16 minecraft:sandstone
execute if score #zs room matches 5 run fill 20 203 5 20 206 7 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 31 206 0 32 209 0 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 31 208 0 36 208 0 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill 27 204 0 27 204 0 minecraft:terracotta
execute if score #zs room matches 5 run fill 36 205 0 39 208 0 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 20 204 31 20 206 36 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 20 201 28 20 203 33 minecraft:sandstone
execute if score #zs room matches 5 run fill 20 202 20 20 204 20 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 20 203 23 20 206 25 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 28 209 39 30 210 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 34 208 39 37 210 39 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 26 204 39 27 204 39 minecraft:terracotta
execute if score #zs room matches 5 run fill 22 209 39 26 209 39 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 59 204 0 59 204 5 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 59 210 0 59 210 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 59 201 9 59 202 9 minecraft:red_sandstone
execute if score #zs room matches 5 run fill 59 203 11 59 205 14 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 59 208 14 59 209 14 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 47 210 0 49 210 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 43 205 0 44 206 0 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 44 203 0 46 204 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 51 202 0 56 203 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 48 209 0 51 210 0 minecraft:sandstone
execute if score #zs room matches 5 run fill 59 202 28 59 205 31 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill 59 204 20 59 205 20 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill 59 201 32 59 203 32 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 59 210 24 59 210 29 minecraft:terracotta
execute if score #zs room matches 5 run fill 59 210 27 59 210 28 minecraft:sandstone
execute if score #zs room matches 5 run fill 50 208 39 55 209 39 minecraft:terracotta
execute if score #zs room matches 5 run fill 56 204 39 59 206 39 minecraft:terracotta
execute if score #zs room matches 5 run fill 44 201 39 47 202 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 56 209 39 59 209 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 20 39 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 1 58 210 19 minecraft:air
execute if score #zs room matches 5 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 20 58 210 38 minecraft:air
execute if score #zs room matches 5 positioned 56 201 36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 58 201 6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 40 201 12 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 28 201 16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 50 201 15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 45 201 21 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 32 201 12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 56 201 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 39 201 20 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 39 201 15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 24 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 24 201 11 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 26 201 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 55 201 2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 27 201 29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 43 201 32 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 37 201 13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 29 201 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 47 201 3 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 52 201 11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 50 201 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 40 201 35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 49 201 9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 45 201 14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 47 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 56 201 25 run function rlk:room/prop/sd_dry
return 6
