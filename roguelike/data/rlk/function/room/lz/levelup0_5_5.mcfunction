# 구역 건설 (levelup0_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 0 59 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 40 201 0 40 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 59 201 0 59 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 0 58 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 19 58 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 41 201 1 58 208 18 minecraft:air
execute if score #zs room matches 2 run fill 41 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 42 200 10 43 200 13 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 43 200 16 44 200 17 minecraft:sand
execute if score #zs room matches 2 run fill 49 200 13 51 200 15 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 56 200 3 57 200 4 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 40 201 12 40 202 16 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 40 210 7 40 210 11 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 59 203 9 59 204 10 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 59 210 7 59 210 8 minecraft:terracotta
execute if score #zs room matches 2 run fill 59 205 6 59 205 11 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 59 208 4 59 208 8 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 47 208 0 51 208 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 50 201 0 54 203 0 minecraft:terracotta
execute if score #zs room matches 2 run fill 48 205 0 50 208 0 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 48 207 19 51 207 19 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 57 202 19 58 202 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 40 210 0 40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 1 58 210 18 minecraft:air
execute if score #zs room matches 2 run fill 55 201 7 58 201 9 minecraft:red_sand
execute if score #zs room matches 2 run fill 55 201 10 55 201 13 minecraft:red_sand
execute if score #zs room matches 2 run fill 58 201 10 58 201 10 minecraft:red_sand
execute if score #zs room matches 2 run fill 56 201 14 56 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill 56 201 10 57 201 11 minecraft:sandstone
execute if score #zs room matches 2 run fill 56 202 10 57 202 11 minecraft:red_sand
execute if score #zs room matches 2 run fill 58 201 11 58 201 12 minecraft:sandstone
execute if score #zs room matches 2 run fill 58 202 11 58 202 12 minecraft:red_sand
execute if score #zs room matches 2 run fill 56 201 12 56 201 13 minecraft:sandstone
execute if score #zs room matches 2 run fill 56 202 12 56 202 13 minecraft:red_sand
execute if score #zs room matches 2 run fill 57 201 14 57 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill 57 202 14 57 202 18 minecraft:red_sand
execute if score #zs room matches 2 run fill 58 201 18 58 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill 58 202 18 58 202 18 minecraft:red_sand
execute if score #zs room matches 2 run fill 57 201 12 57 202 13 minecraft:sandstone
execute if score #zs room matches 2 run fill 57 203 12 57 203 13 minecraft:red_sand
execute if score #zs room matches 2 run fill 58 201 13 58 202 17 minecraft:sandstone
execute if score #zs room matches 2 run fill 58 203 13 58 203 17 minecraft:red_sand
execute if score #zs room matches 2 run fill 43 201 7 44 205 8 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 43 206 7 44 206 8 minecraft:red_sand
execute if score #zs room matches 2 positioned 43 201 13 run function rlk:room/prop/sd_pots
execute if score #zs room matches 2 positioned 56 202 16 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned 42 201 13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 48 201 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 44 201 6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 58 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 57 203 15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 41 201 16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock 43 207 7 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 43 207 8 minecraft:dead_bush keep
return 3
