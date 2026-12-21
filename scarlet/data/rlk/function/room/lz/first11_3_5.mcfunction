# 구역 건설 (first11_3, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 20 39 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 39 39 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 21 39 208 38 minecraft:air
execute if score #zs room matches 1 run fill 21 209 21 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 20 59 200 39 minecraft:red_sand
execute if score #zs room matches 2 run fill 59 201 20 59 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 40 201 20 58 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 40 201 21 58 208 39 minecraft:air
execute if score #zs room matches 3 run fill 40 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 40 59 200 59 minecraft:red_sand
execute if score #zs room matches 3 run fill 40 201 40 40 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 59 201 40 59 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 41 201 59 58 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill 41 201 40 58 208 58 minecraft:air
execute if score #zs room matches 4 run fill 41 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 52 200 38 56 200 40 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 42 200 51 45 200 52 minecraft:sandstone
execute if score #zs room matches 4 run fill 54 200 33 55 200 34 minecraft:sandstone
execute if score #zs room matches 4 run fill 49 200 47 50 200 49 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 21 200 26 22 200 29 minecraft:sandstone
execute if score #zs room matches 4 run fill 43 200 44 45 200 47 minecraft:sandstone
execute if score #zs room matches 4 run fill 20 208 30 20 210 33 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 20 204 35 20 204 39 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 20 206 21 20 207 25 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 25 210 20 30 210 20 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 35 208 20 35 210 20 minecraft:sandstone
execute if score #zs room matches 4 run fill 32 208 39 36 209 39 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 32 208 39 34 208 39 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 26 202 39 29 205 39 minecraft:sandstone
execute if score #zs room matches 4 run fill 32 206 39 32 209 39 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 20 204 39 20 205 39 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 59 205 34 59 206 36 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 59 208 31 59 209 31 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 59 202 27 59 203 27 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 59 209 22 59 210 23 minecraft:terracotta
execute if score #zs room matches 4 run fill 49 206 20 51 207 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 46 210 20 51 210 20 minecraft:sandstone
execute if score #zs room matches 4 run fill 52 206 20 54 208 20 minecraft:sandstone
execute if score #zs room matches 4 run fill 40 203 56 40 206 57 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 40 207 52 40 208 57 minecraft:sandstone
execute if score #zs room matches 4 run fill 59 205 51 59 205 55 minecraft:sandstone
execute if score #zs room matches 4 run fill 59 209 40 59 209 40 minecraft:sandstone
execute if score #zs room matches 4 run fill 59 205 40 59 205 45 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 59 201 54 59 203 54 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 59 204 41 59 206 42 minecraft:sandstone
execute if score #zs room matches 4 run fill 55 210 59 59 210 59 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 55 210 59 56 210 59 minecraft:sandstone
execute if score #zs room matches 4 run fill 43 202 59 43 203 59 minecraft:sandstone
execute if score #zs room matches 4 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 21 58 210 39 minecraft:air
execute if score #zs room matches 5 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 40 58 210 58 minecraft:air
execute if score #zs room matches 5 run fill 22 201 21 32 201 22 minecraft:red_sand
execute if score #zs room matches 5 run fill 54 201 21 54 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill 21 201 22 21 201 23 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 22 33 201 24 minecraft:red_sand
execute if score #zs room matches 5 run fill 53 201 22 53 201 24 minecraft:red_sand
execute if score #zs room matches 5 run fill 22 201 23 28 201 23 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 23 32 201 25 minecraft:red_sand
execute if score #zs room matches 5 run fill 26 201 24 28 201 29 minecraft:red_sand
execute if score #zs room matches 5 run fill 29 201 25 30 201 26 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 26 31 201 26 minecraft:red_sand
execute if score #zs room matches 5 run fill 55 201 26 58 201 26 minecraft:red_sand
execute if score #zs room matches 5 run fill 29 201 27 29 201 29 minecraft:red_sand
execute if score #zs room matches 5 run fill 41 201 27 41 201 28 minecraft:red_sand
execute if score #zs room matches 5 run fill 58 201 27 58 201 27 minecraft:red_sand
execute if score #zs room matches 5 run fill 39 201 28 40 201 28 minecraft:red_sand
execute if score #zs room matches 5 run fill 42 201 28 42 201 34 minecraft:red_sand
execute if score #zs room matches 5 run fill 39 201 29 39 201 29 minecraft:red_sand
execute if score #zs room matches 5 run fill 38 201 30 38 201 33 minecraft:red_sand
execute if score #zs room matches 5 run fill 37 201 31 37 201 31 minecraft:red_sand
execute if score #zs room matches 5 run fill 39 201 33 39 201 34 minecraft:red_sand
execute if score #zs room matches 5 run fill 40 201 34 41 201 34 minecraft:red_sand
execute if score #zs room matches 5 run fill 43 201 34 43 201 34 minecraft:red_sand
execute if score #zs room matches 5 run fill 41 201 35 41 201 35 minecraft:red_sand
execute if score #zs room matches 5 run fill 56 201 44 58 201 54 minecraft:red_sand
execute if score #zs room matches 5 run fill 55 201 45 55 201 53 minecraft:red_sand
execute if score #zs room matches 5 run fill 54 201 46 54 201 55 minecraft:red_sand
execute if score #zs room matches 5 run fill 53 201 47 53 201 56 minecraft:red_sand
execute if score #zs room matches 5 run fill 49 201 50 52 201 56 minecraft:red_sand
execute if score #zs room matches 5 run fill 48 201 51 48 201 51 minecraft:red_sand
execute if score #zs room matches 5 run fill 55 201 21 58 201 25 minecraft:sandstone
execute if score #zs room matches 5 run fill 55 202 21 58 202 25 minecraft:red_sand
execute if score #zs room matches 5 run fill 30 201 27 30 201 28 minecraft:sandstone
execute if score #zs room matches 5 run fill 30 202 27 30 202 28 minecraft:red_sand
execute if score #zs room matches 5 run fill 40 201 29 41 201 33 minecraft:sandstone
execute if score #zs room matches 5 run fill 40 202 29 41 202 33 minecraft:red_sand
execute if score #zs room matches 5 run fill 39 201 30 39 201 32 minecraft:sandstone
execute if score #zs room matches 5 run fill 39 202 30 39 202 32 minecraft:red_sand
execute if score #zs room matches 5 run fill 30 201 29 30 201 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 30 202 29 30 202 29 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 28 31 202 28 minecraft:sandstone
execute if score #zs room matches 5 run fill 31 203 28 31 203 28 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 29 31 202 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 31 203 29 31 203 29 minecraft:red_sand
execute if score #zs room matches 5 run fill 31 201 27 31 202 27 minecraft:terracotta
execute if score #zs room matches 5 run fill 31 203 27 31 203 27 minecraft:red_sand
execute if score #zs room matches 5 run fill 33 201 26 35 203 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 33 204 26 35 204 29 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 28 32 203 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 32 204 28 32 204 29 minecraft:red_sand
execute if score #zs room matches 5 run fill 32 201 26 32 203 27 minecraft:terracotta
execute if score #zs room matches 5 run fill 32 204 26 32 204 27 minecraft:red_sand
execute if score #zs room matches 5 run fill 36 201 26 38 203 29 minecraft:terracotta
execute if score #zs room matches 5 run fill 36 204 26 38 204 29 minecraft:red_sand
execute if score #zs room matches 5 run fill 51 201 47 52 205 47 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 51 206 47 52 206 47 minecraft:red_sand
execute if score #zs room matches 5 run fill 51 201 48 52 205 48 minecraft:terracotta
execute if score #zs room matches 5 run fill 51 206 48 52 206 48 minecraft:red_sand
execute if score #zs room matches 5 run fill 29 201 23 30 207 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 29 208 23 30 208 23 minecraft:red_sand
execute if score #zs room matches 5 run fill 47 201 23 48 207 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 47 208 23 48 208 23 minecraft:red_sand
execute if score #zs room matches 5 run fill 29 201 24 29 207 24 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 29 208 24 29 208 24 minecraft:red_sand
execute if score #zs room matches 5 run fill 48 201 24 48 207 24 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill 48 208 24 48 208 24 minecraft:red_sand
execute if score #zs room matches 5 run fill 36 201 21 38 207 23 minecraft:terracotta
execute if score #zs room matches 5 run fill 36 208 21 38 208 23 minecraft:red_sand
execute if score #zs room matches 5 run fill 30 201 24 30 207 24 minecraft:terracotta
execute if score #zs room matches 5 run fill 30 208 24 30 208 24 minecraft:red_sand
execute if score #zs room matches 5 run fill 47 201 24 47 207 24 minecraft:terracotta
execute if score #zs room matches 5 run fill 47 208 24 47 208 24 minecraft:red_sand
execute if score #zs room matches 5 positioned 45 201 36 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 41 201 47 run function rlk:room/prop/sd_pots
execute if score #zs room matches 5 positioned 48 201 38 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 5 positioned 44 201 48 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 5 positioned 42 201 45 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 54 201 29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 55 201 56 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 29 202 25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 57 201 41 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 22 201 38 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 50 201 29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 54 201 36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 39 201 26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 53 201 44 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 53 201 28 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 25 201 27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 50 202 56 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 55 201 58 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 45 201 47 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 40 201 21 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 45 201 38 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 run setblock 36 209 23 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 38 209 23 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 47 209 24 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 52 207 47 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock 52 207 48 minecraft:dead_bush keep
return 6
