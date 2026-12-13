# 구역 건설 (first10_4, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 40 201 20 40 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 59 201 20 59 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 20 58 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 21 58 208 39 minecraft:air
execute if score #zs room matches 1 run fill 41 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 40 59 200 59 minecraft:red_sand
execute if score #zs room matches 2 run fill 40 201 40 40 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 59 201 40 59 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 41 201 59 58 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 41 201 40 58 208 58 minecraft:air
execute if score #zs room matches 3 run fill 41 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 41 200 46 42 200 47 minecraft:sand
execute if score #zs room matches 3 run fill 45 200 44 46 200 47 minecraft:sand
execute if score #zs room matches 3 run fill 51 200 43 54 200 44 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 56 200 42 58 200 45 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 53 200 53 54 200 55 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 42 200 55 43 200 56 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 40 207 29 40 207 33 minecraft:sandstone
execute if score #zs room matches 3 run fill 40 210 22 40 210 25 minecraft:terracotta
execute if score #zs room matches 3 run fill 40 201 20 40 203 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 59 210 30 59 210 35 minecraft:sandstone
execute if score #zs room matches 3 run fill 59 206 20 59 209 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 59 208 20 59 209 21 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 45 209 20 46 209 20 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 40 203 56 40 205 58 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 40 207 48 40 208 53 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 40 208 46 40 209 46 minecraft:sandstone
execute if score #zs room matches 3 run fill 59 208 41 59 209 45 minecraft:sandstone
execute if score #zs room matches 3 run fill 59 207 53 59 208 55 minecraft:sandstone
execute if score #zs room matches 3 run fill 59 201 50 59 203 53 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 59 201 55 59 202 57 minecraft:sandstone
execute if score #zs room matches 3 run fill 55 205 59 59 205 59 minecraft:sandstone
execute if score #zs room matches 3 run fill 52 208 59 56 208 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 41 201 59 41 201 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 21 58 210 39 minecraft:air
execute if score #zs room matches 3 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 40 58 210 58 minecraft:air
execute if score #zs room matches 3 run fill 55 201 31 58 201 36 minecraft:red_sand
execute if score #zs room matches 3 run fill 54 201 32 54 201 35 minecraft:red_sand
execute if score #zs room matches 3 run fill 53 201 33 53 201 35 minecraft:red_sand
execute if score #zs room matches 3 run fill 58 201 37 58 201 39 minecraft:red_sand
execute if score #zs room matches 3 run fill 46 201 48 48 201 51 minecraft:red_sand
execute if score #zs room matches 3 run fill 49 201 49 49 201 51 minecraft:red_sand
execute if score #zs room matches 3 run fill 50 201 51 51 201 52 minecraft:red_sand
execute if score #zs room matches 3 run fill 46 201 52 46 201 57 minecraft:red_sand
execute if score #zs room matches 3 run fill 51 201 53 51 201 57 minecraft:red_sand
execute if score #zs room matches 3 run fill 45 201 56 45 201 57 minecraft:red_sand
execute if score #zs room matches 3 run fill 50 201 56 50 201 57 minecraft:red_sand
execute if score #zs room matches 3 run fill 47 201 57 49 201 58 minecraft:red_sand
execute if score #zs room matches 3 run fill 47 201 52 49 201 56 minecraft:sandstone
execute if score #zs room matches 3 run fill 47 202 52 49 202 56 minecraft:red_sand
execute if score #zs room matches 3 run fill 50 201 53 50 201 55 minecraft:sandstone
execute if score #zs room matches 3 run fill 50 202 53 50 202 55 minecraft:red_sand
execute if score #zs room matches 3 run fill 51 201 30 51 205 32 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 51 206 30 51 206 32 minecraft:red_sand
execute if score #zs room matches 3 run fill 50 201 31 50 205 31 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 50 206 31 50 206 31 minecraft:red_sand
execute if score #zs room matches 3 run fill 52 201 31 52 205 31 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 52 206 31 52 206 31 minecraft:red_sand
execute if score #zs room matches 3 run fill 53 201 47 54 205 47 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 53 206 47 54 206 47 minecraft:red_sand
execute if score #zs room matches 3 run fill 52 201 48 54 205 48 minecraft:terracotta
execute if score #zs room matches 3 run fill 52 206 48 54 206 48 minecraft:red_sand
execute if score #zs room matches 3 run fill 52 201 49 53 205 49 minecraft:terracotta
execute if score #zs room matches 3 run fill 52 206 49 53 206 49 minecraft:red_sand
execute if score #zs room matches 3 run fill 41 201 24 41 206 25 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 41 207 24 41 207 25 minecraft:red_sand
execute if score #zs room matches 3 run fill 42 201 24 42 206 27 minecraft:terracotta
execute if score #zs room matches 3 run fill 42 207 24 42 207 27 minecraft:red_sand
execute if score #zs room matches 3 run fill 41 201 26 41 206 27 minecraft:terracotta
execute if score #zs room matches 3 run fill 41 207 26 41 207 27 minecraft:red_sand
execute if score #zs room matches 3 positioned 43 201 32 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 3 positioned 45 201 29 run function rlk:room/prop/sd_palm
execute if score #zs room matches 3 positioned 51 201 23 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 3 positioned 53 201 50 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned 41 201 40 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned 46 201 32 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned 53 201 24 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned 50 201 26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned 43 201 41 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned 51 202 52 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned 45 201 53 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned 51 202 53 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned 45 201 35 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 run setblock 41 208 24 minecraft:dead_bush keep
execute if score #zs room matches 3 run setblock 41 208 26 minecraft:dead_bush keep
execute if score #zs room matches 3 run setblock 42 208 24 minecraft:dead_bush keep
execute if score #zs room matches 3 run setblock 42 208 27 minecraft:dead_bush keep
execute if score #zs room matches 3 run setblock 52 207 48 minecraft:dead_bush keep
execute if score #zs room matches 3 run setblock 53 207 49 minecraft:dead_bush keep
execute if score #zs room matches 3 run setblock 54 207 48 minecraft:dead_bush keep
return 4
