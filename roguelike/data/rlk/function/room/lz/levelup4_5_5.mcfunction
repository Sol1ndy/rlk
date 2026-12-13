# 구역 건설 (levelup4_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 40 19 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 40 0 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 40 19 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 40 18 209 40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 59 18 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 41 18 208 58 minecraft:air
execute if score #zs room matches 2 run fill 1 209 41 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 10 200 45 13 200 47 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 6 200 44 7 200 46 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 2 200 51 4 200 54 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 6 200 54 7 200 55 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 202 52 0 204 54 minecraft:terracotta
execute if score #zs room matches 2 run fill 0 202 43 0 202 48 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 0 209 46 0 210 51 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 0 209 48 0 210 52 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 0 207 52 0 207 54 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 203 49 19 204 50 minecraft:terracotta
execute if score #zs room matches 2 run fill 19 206 42 19 209 44 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 19 206 52 19 207 53 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 19 209 42 19 210 42 minecraft:terracotta
execute if score #zs room matches 2 run fill 15 204 40 17 207 40 minecraft:sandstone
execute if score #zs room matches 2 run fill 5 201 40 7 202 40 minecraft:sandstone
execute if score #zs room matches 2 run fill 12 204 40 17 206 40 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 0 209 59 0 210 59 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 8 206 59 10 206 59 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 12 201 59 12 203 59 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 11 207 59 14 208 59 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 40 18 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 41 18 210 58 minecraft:air
execute if score #zs room matches 2 run fill 15 201 54 17 201 54 minecraft:red_sand
execute if score #zs room matches 2 run fill 12 201 55 14 201 55 minecraft:red_sand
execute if score #zs room matches 2 run fill 16 201 55 18 201 55 minecraft:red_sand
execute if score #zs room matches 2 run fill 11 201 56 12 201 57 minecraft:red_sand
execute if score #zs room matches 2 run fill 18 201 56 18 201 57 minecraft:red_sand
execute if score #zs room matches 2 run fill 11 201 58 11 201 58 minecraft:red_sand
execute if score #zs room matches 2 run fill 15 201 55 15 201 58 minecraft:sandstone
execute if score #zs room matches 2 run fill 15 202 55 15 202 58 minecraft:red_sand
execute if score #zs room matches 2 run fill 13 201 56 14 201 58 minecraft:sandstone
execute if score #zs room matches 2 run fill 13 202 56 14 202 58 minecraft:red_sand
execute if score #zs room matches 2 run fill 16 201 56 17 201 58 minecraft:sandstone
execute if score #zs room matches 2 run fill 16 202 56 17 202 58 minecraft:red_sand
execute if score #zs room matches 2 run fill 12 201 58 12 201 58 minecraft:sandstone
execute if score #zs room matches 2 run fill 12 202 58 12 202 58 minecraft:red_sand
execute if score #zs room matches 2 run fill 18 201 58 18 201 58 minecraft:sandstone
execute if score #zs room matches 2 run fill 18 202 58 18 202 58 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 49 4 206 49 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 3 207 49 4 207 49 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 50 4 206 50 minecraft:terracotta
execute if score #zs room matches 2 run fill 3 207 50 4 207 50 minecraft:red_sand
execute if score #zs room matches 2 positioned 5 201 56 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned 18 201 51 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned 17 201 47 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned 1 201 55 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned 3 201 58 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned 15 203 57 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 4 201 48 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 12 201 45 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 5 201 57 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 11 201 47 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 7 201 41 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 run setblock 4 208 49 minecraft:dead_bush keep
return 3
