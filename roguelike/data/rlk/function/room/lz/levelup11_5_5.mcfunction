# 구역 건설 (levelup11_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 40 39 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 40 20 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 40 39 209 40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 59 39 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 41 39 208 58 minecraft:air
execute if score #zs room matches 1 run fill 21 209 41 39 209 58 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 40 201 20 40 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 59 201 20 59 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 20 58 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 21 58 208 39 minecraft:air
execute if score #zs room matches 1 run fill 41 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill 59 201 40 59 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 59 58 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 40 58 208 58 minecraft:air
execute if score #zs room matches 1 run fill 40 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 42 200 51 45 200 54 minecraft:sandstone
execute if score #zs room matches 1 run fill 45 200 28 46 200 29 minecraft:sand
execute if score #zs room matches 1 run fill 26 200 54 28 200 57 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 42 200 52 46 200 53 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 46 200 21 47 200 23 minecraft:sand
execute if score #zs room matches 1 run fill 47 200 34 48 200 36 minecraft:sandstone
execute if score #zs room matches 1 run fill 31 200 54 35 200 57 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 20 201 41 20 201 44 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 20 201 46 20 201 51 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 20 201 45 20 202 48 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 20 206 40 21 206 40 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 24 209 40 29 210 40 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 25 210 40 29 210 40 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 34 210 40 37 210 40 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 21 206 59 21 207 59 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 28 207 59 30 209 59 minecraft:sandstone
execute if score #zs room matches 1 run fill 35 201 59 37 201 59 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 30 201 59 35 203 59 minecraft:sandstone
execute if score #zs room matches 1 run fill 40 203 31 40 203 35 minecraft:sandstone
execute if score #zs room matches 1 run fill 40 201 34 40 203 37 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 59 203 26 59 204 31 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 59 207 33 59 210 35 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 59 204 31 59 206 31 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 53 207 20 56 209 20 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 55 206 20 57 206 20 minecraft:sandstone
execute if score #zs room matches 1 run fill 52 210 20 55 210 20 minecraft:sandstone
execute if score #zs room matches 1 run fill 59 208 44 59 208 44 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 59 206 51 59 206 51 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 59 208 46 59 209 51 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 45 203 59 45 206 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 42 205 59 46 208 59 minecraft:sandstone
execute if score #zs room matches 1 run fill 49 210 59 50 210 59 minecraft:terracotta
execute if score #zs room matches 1 run fill 53 206 59 56 208 59 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 44 209 59 46 210 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 50 201 59 54 202 59 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 40 39 210 40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 59 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 41 39 210 58 minecraft:air
execute if score #zs room matches 1 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 41 210 21 58 210 39 minecraft:air
execute if score #zs room matches 1 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 40 58 210 58 minecraft:air
execute if score #zs room matches 1 run fill 43 201 21 43 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 25 42 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 34 46 201 34 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 35 42 201 35 minecraft:red_sand
execute if score #zs room matches 1 run fill 46 201 35 46 201 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 43 201 38 43 201 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 55 201 38 56 201 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 44 201 39 45 201 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 47 201 39 47 201 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 50 201 39 54 201 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 57 201 39 58 201 41 minecraft:red_sand
execute if score #zs room matches 1 run fill 45 201 40 45 201 40 minecraft:red_sand
execute if score #zs room matches 1 run fill 49 201 40 52 201 40 minecraft:red_sand
execute if score #zs room matches 1 run fill 56 201 40 56 201 40 minecraft:red_sand
execute if score #zs room matches 1 run fill 49 201 41 51 201 41 minecraft:red_sand
execute if score #zs room matches 1 run fill 48 201 42 50 201 42 minecraft:red_sand
execute if score #zs room matches 1 run fill 58 201 42 58 201 42 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 43 23 201 43 minecraft:red_sand
execute if score #zs room matches 1 run fill 48 201 43 49 201 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 23 201 44 23 201 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 50 201 45 54 201 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 46 27 201 46 minecraft:red_sand
execute if score #zs room matches 1 run fill 55 201 46 55 201 54 minecraft:red_sand
execute if score #zs room matches 1 run fill 58 201 46 58 201 49 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 47 26 201 50 minecraft:red_sand
execute if score #zs room matches 1 run fill 57 201 47 57 201 49 minecraft:red_sand
execute if score #zs room matches 1 run fill 56 201 48 56 201 52 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 49 28 201 50 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 50 25 201 50 minecraft:red_sand
execute if score #zs room matches 1 run fill 57 201 51 57 201 53 minecraft:red_sand
execute if score #zs room matches 1 run fill 58 201 52 58 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 49 201 55 54 201 55 minecraft:red_sand
execute if score #zs room matches 1 run fill 49 201 56 50 201 56 minecraft:red_sand
execute if score #zs room matches 1 run fill 50 201 57 51 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 57 201 57 57 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 52 201 58 52 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 56 201 58 56 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 21 42 201 24 minecraft:sandstone
execute if score #zs room matches 1 run fill 42 202 21 42 202 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 24 41 201 24 minecraft:sandstone
execute if score #zs room matches 1 run fill 41 202 24 41 202 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 45 201 35 45 201 38 minecraft:sandstone
execute if score #zs room matches 1 run fill 45 202 35 45 202 38 minecraft:red_sand
execute if score #zs room matches 1 run fill 43 201 37 44 201 37 minecraft:sandstone
execute if score #zs room matches 1 run fill 43 202 37 44 202 37 minecraft:red_sand
execute if score #zs room matches 1 run fill 44 201 38 44 201 38 minecraft:sandstone
execute if score #zs room matches 1 run fill 44 202 38 44 202 38 minecraft:red_sand
execute if score #zs room matches 1 run fill 53 201 40 55 201 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 53 202 40 55 202 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 52 201 41 52 201 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 52 202 41 52 202 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 56 201 41 56 201 47 minecraft:sandstone
execute if score #zs room matches 1 run fill 56 202 41 56 202 47 minecraft:red_sand
execute if score #zs room matches 1 run fill 51 201 42 51 201 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 51 202 42 51 202 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 57 201 42 57 201 46 minecraft:sandstone
execute if score #zs room matches 1 run fill 57 202 42 57 202 46 minecraft:red_sand
execute if score #zs room matches 1 run fill 50 201 43 50 201 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 50 202 43 50 202 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 58 201 43 58 201 45 minecraft:sandstone
execute if score #zs room matches 1 run fill 58 202 43 58 202 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 44 22 201 44 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 202 44 22 202 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 22 201 45 22 201 45 minecraft:sandstone
execute if score #zs room matches 1 run fill 22 202 45 22 202 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 55 201 45 55 201 45 minecraft:sandstone
execute if score #zs room matches 1 run fill 55 202 45 55 202 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 23 201 46 23 201 46 minecraft:sandstone
execute if score #zs room matches 1 run fill 23 202 46 23 202 46 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 47 25 201 47 minecraft:sandstone
execute if score #zs room matches 1 run fill 24 202 47 25 202 47 minecraft:red_sand
execute if score #zs room matches 1 run fill 25 201 48 25 201 49 minecraft:sandstone
execute if score #zs room matches 1 run fill 25 202 48 25 202 49 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 49 24 201 49 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 202 49 24 202 49 minecraft:red_sand
execute if score #zs room matches 1 run fill 56 201 53 56 201 57 minecraft:sandstone
execute if score #zs room matches 1 run fill 56 202 53 56 202 57 minecraft:red_sand
execute if score #zs room matches 1 run fill 57 201 54 57 201 56 minecraft:sandstone
execute if score #zs room matches 1 run fill 57 202 54 57 202 56 minecraft:red_sand
execute if score #zs room matches 1 run fill 55 201 55 55 201 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 55 202 55 55 202 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 51 201 56 54 201 56 minecraft:sandstone
execute if score #zs room matches 1 run fill 51 202 56 54 202 56 minecraft:red_sand
execute if score #zs room matches 1 run fill 52 201 57 54 201 57 minecraft:sandstone
execute if score #zs room matches 1 run fill 52 202 57 54 202 57 minecraft:red_sand
execute if score #zs room matches 1 run fill 53 201 58 54 201 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 53 202 58 54 202 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 21 41 202 23 minecraft:sandstone
execute if score #zs room matches 1 run fill 41 203 21 41 203 23 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 45 21 202 45 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 203 45 21 203 45 minecraft:red_sand
execute if score #zs room matches 1 run fill 22 201 46 22 202 48 minecraft:sandstone
execute if score #zs room matches 1 run fill 22 203 46 22 203 48 minecraft:red_sand
execute if score #zs room matches 1 run fill 23 201 47 23 202 48 minecraft:sandstone
execute if score #zs room matches 1 run fill 23 203 47 23 203 48 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 48 24 202 48 minecraft:sandstone
execute if score #zs room matches 1 run fill 24 203 48 24 203 48 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 44 43 205 44 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 42 206 44 43 206 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 40 201 40 42 205 42 minecraft:terracotta
execute if score #zs room matches 1 run fill 40 206 40 42 206 42 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 43 43 205 43 minecraft:terracotta
execute if score #zs room matches 1 run fill 42 206 43 43 206 43 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 36 44 207 36 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 41 208 36 44 208 36 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 37 42 207 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 41 208 37 42 208 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 48 21 207 48 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 21 208 48 21 208 48 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 48 28 207 48 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 27 208 48 28 208 48 minecraft:red_sand
execute if score #zs room matches 1 run fill 43 201 35 44 207 35 minecraft:terracotta
execute if score #zs room matches 1 run fill 43 208 35 44 208 35 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 46 21 207 47 minecraft:terracotta
execute if score #zs room matches 1 run fill 21 208 46 21 208 47 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 47 28 207 47 minecraft:terracotta
execute if score #zs room matches 1 run fill 27 208 47 28 208 47 minecraft:red_sand
execute if score #zs room matches 1 run fill 48 186 29 53 199 37 minecraft:sandstone
execute if score #zs room matches 1 run fill 32 186 48 38 199 56 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 186 52 29 199 56 minecraft:sandstone
execute if score #zs room matches 1 run fill 31 186 52 33 199 56 minecraft:sandstone
execute if score #zs room matches 1 run fill 37 186 52 40 199 56 minecraft:sandstone
execute if score #zs room matches 1 run fill 49 186 30 52 186 36 minecraft:sandstone
execute if score #zs room matches 1 run fill 49 187 30 52 188 36 minecraft:sand
execute if score #zs room matches 1 run fill 49 189 30 52 201 36 minecraft:air
execute if score #zs room matches 1 run fill 33 186 49 37 186 55 minecraft:sandstone
execute if score #zs room matches 1 run fill 33 187 49 37 188 55 minecraft:sand
execute if score #zs room matches 1 run fill 33 189 49 37 201 55 minecraft:air
execute if score #zs room matches 1 run fill 21 186 53 28 186 55 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 187 53 28 188 55 minecraft:sand
execute if score #zs room matches 1 run fill 21 189 53 28 201 55 minecraft:air
execute if score #zs room matches 1 run fill 32 186 53 32 186 55 minecraft:sandstone
execute if score #zs room matches 1 run fill 32 187 53 32 188 55 minecraft:sand
execute if score #zs room matches 1 run fill 32 189 53 32 201 55 minecraft:air
execute if score #zs room matches 1 run fill 38 186 53 39 186 55 minecraft:sandstone
execute if score #zs room matches 1 run fill 38 187 53 39 188 55 minecraft:sand
execute if score #zs room matches 2 run fill 38 189 53 39 201 55 minecraft:air
execute if score #zs room matches 3 positioned 47 201 56 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 4 positioned 31 201 47 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 36 201 48 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned 55 201 28 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 7 positioned 46 202 39 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned 43 201 28 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 8 positioned 23 202 50 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned 57 201 36 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned 38 201 45 run function rlk:room/prop/sd_palm
execute if score #zs room matches 8 positioned 43 201 48 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 8 positioned 41 201 29 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned 23 203 49 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 55 202 54 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 43 201 42 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 57 201 31 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 50 201 37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 51 202 57 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 46 202 34 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 58 201 29 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 57 201 23 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 52 201 27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 57 203 46 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 32 201 55 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 45 201 53 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 50 201 52 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 41 203 24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 43 201 48 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 47 201 38 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 44 201 47 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 run setblock 21 209 46 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 27 209 48 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 28 209 47 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 41 209 36 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 41 209 37 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 42 207 42 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 43 209 35 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 43 207 43 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 44 209 36 minecraft:dead_bush keep
return 9
