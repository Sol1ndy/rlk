# 구역 건설 (levelup4_6, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill 40 201 40 40 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 59 201 40 59 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 40 58 209 40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 59 58 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 41 201 41 58 208 58 minecraft:air
execute if score #zs room matches 2 run fill 41 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 49 200 43 52 200 44 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 43 200 46 47 200 48 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 40 206 49 40 206 51 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 40 210 57 40 210 57 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 59 201 41 59 201 42 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 59 206 51 59 207 56 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 54 210 40 56 210 40 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 42 205 40 44 208 40 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 46 201 59 50 204 59 minecraft:sandstone
execute if score #zs room matches 2 run fill 43 207 59 48 210 59 minecraft:terracotta
execute if score #zs room matches 2 run fill 49 206 59 50 207 59 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 48 208 59 52 210 59 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 41 58 210 58 minecraft:air
execute if score #zs room matches 2 run fill 41 201 52 42 201 53 minecraft:red_sand
execute if score #zs room matches 2 run fill 43 201 54 44 201 54 minecraft:red_sand
execute if score #zs room matches 2 run fill 55 201 54 56 201 58 minecraft:red_sand
execute if score #zs room matches 2 run fill 44 201 55 54 201 57 minecraft:red_sand
execute if score #zs room matches 2 run fill 57 201 55 57 201 55 minecraft:red_sand
execute if score #zs room matches 2 run fill 44 201 58 44 201 58 minecraft:red_sand
execute if score #zs room matches 2 run fill 46 201 58 54 201 58 minecraft:red_sand
execute if score #zs room matches 2 run fill 41 201 54 42 201 58 minecraft:sandstone
execute if score #zs room matches 2 run fill 41 202 54 42 202 58 minecraft:red_sand
execute if score #zs room matches 2 run fill 43 201 55 43 201 58 minecraft:sandstone
execute if score #zs room matches 2 run fill 43 202 55 43 202 58 minecraft:red_sand
execute if score #zs room matches 2 positioned 47 202 57 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned 56 201 43 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 2 positioned 48 201 46 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 57 201 47 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 52 201 45 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 56 201 42 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 52 201 53 run function rlk:room/prop/sd_dry
return 3
