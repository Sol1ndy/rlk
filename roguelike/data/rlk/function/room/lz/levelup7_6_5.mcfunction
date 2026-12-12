# 구역 건설 (levelup7_6, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill 40 201 40 40 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 59 201 40 59 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 40 58 209 40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 59 58 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 41 201 41 58 208 58 minecraft:air
execute if score #zs room matches 2 run fill 41 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 41 200 54 42 200 55 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 44 200 54 45 200 56 minecraft:sandstone
execute if score #zs room matches 2 run fill 40 203 49 40 203 53 minecraft:terracotta
execute if score #zs room matches 2 run fill 40 204 41 40 206 42 minecraft:sandstone
execute if score #zs room matches 2 run fill 40 209 50 40 210 52 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 40 207 54 40 209 58 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 59 201 51 59 202 54 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 59 210 52 59 210 56 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 59 201 55 59 201 56 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 59 202 48 59 203 48 minecraft:terracotta
execute if score #zs room matches 2 run fill 59 203 49 59 204 53 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 57 204 40 58 204 40 minecraft:sandstone
execute if score #zs room matches 2 run fill 43 201 40 46 201 40 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 51 202 40 53 204 40 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 48 203 40 48 206 40 minecraft:sandstone
execute if score #zs room matches 2 run fill 46 202 40 50 203 40 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 42 209 59 47 209 59 minecraft:terracotta
execute if score #zs room matches 2 run fill 54 201 59 54 203 59 minecraft:sandstone
execute if score #zs room matches 2 run fill 52 201 59 55 201 59 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 49 208 59 52 208 59 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 41 58 210 58 minecraft:air
execute if score #zs room matches 2 run fill 55 201 41 57 201 42 minecraft:red_sand
execute if score #zs room matches 2 run fill 53 201 42 54 201 43 minecraft:red_sand
execute if score #zs room matches 2 run fill 58 201 42 58 201 43 minecraft:red_sand
execute if score #zs room matches 2 run fill 52 201 43 52 201 45 minecraft:red_sand
execute if score #zs room matches 2 run fill 53 201 44 53 201 45 minecraft:red_sand
execute if score #zs room matches 2 run fill 51 201 45 51 201 45 minecraft:red_sand
execute if score #zs room matches 2 run fill 54 201 45 54 201 45 minecraft:red_sand
execute if score #zs room matches 2 run fill 55 201 46 57 201 46 minecraft:red_sand
execute if score #zs room matches 2 run fill 58 201 47 58 201 53 minecraft:red_sand
execute if score #zs room matches 2 run fill 55 201 54 57 201 54 minecraft:red_sand
execute if score #zs room matches 2 run fill 56 201 55 58 201 55 minecraft:red_sand
execute if score #zs room matches 2 run fill 55 201 43 57 201 45 minecraft:sandstone
execute if score #zs room matches 2 run fill 55 202 43 57 202 45 minecraft:red_sand
execute if score #zs room matches 2 run fill 54 201 44 54 201 44 minecraft:sandstone
execute if score #zs room matches 2 run fill 54 202 44 54 202 44 minecraft:red_sand
execute if score #zs room matches 2 run fill 58 201 44 58 201 46 minecraft:sandstone
execute if score #zs room matches 2 run fill 58 202 44 58 202 46 minecraft:red_sand
execute if score #zs room matches 2 run fill 58 201 54 58 201 54 minecraft:sandstone
execute if score #zs room matches 2 run fill 58 202 54 58 202 54 minecraft:red_sand
execute if score #zs room matches 2 positioned 48 201 55 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned 43 201 43 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned 50 201 42 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 56 203 43 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 50 201 52 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 50 201 51 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 51 201 43 run function rlk:room/prop/sd_bush
return 3
