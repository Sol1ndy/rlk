# 구역 건설 (normal26_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 20 39 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 39 39 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 21 39 208 38 minecraft:air
execute if score #zs room matches 1 run fill 21 209 21 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 59 201 20 59 209 39 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 20 58 209 20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 21 58 208 39 minecraft:air
execute if score #zs room matches 1 run fill 40 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill 40 201 40 40 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 59 201 40 59 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 59 58 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 40 58 208 58 minecraft:air
execute if score #zs room matches 1 run fill 41 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 56 200 31 57 200 33 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 46 200 27 48 200 30 minecraft:sand
execute if score #zs room matches 1 run fill 33 200 24 36 200 26 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 30 200 34 32 200 36 minecraft:sandstone
execute if score #zs room matches 1 run fill 51 200 45 53 200 46 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 28 200 23 31 200 24 minecraft:sandstone
execute if score #zs room matches 1 run fill 52 200 39 53 200 42 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 20 209 22 20 210 24 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 20 202 23 20 204 25 minecraft:terracotta
execute if score #zs room matches 1 run fill 20 208 32 20 208 34 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 31 208 20 36 208 20 minecraft:terracotta
execute if score #zs room matches 1 run fill 28 210 20 31 210 20 minecraft:sandstone
execute if score #zs room matches 1 run fill 28 209 39 30 210 39 minecraft:sandstone
execute if score #zs room matches 1 run fill 23 202 39 27 203 39 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 35 209 39 39 209 39 minecraft:terracotta
execute if score #zs room matches 1 run fill 28 206 39 29 208 39 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 31 202 39 36 202 39 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 59 208 20 59 209 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 59 202 27 59 204 30 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 59 203 23 59 204 26 minecraft:sandstone
execute if score #zs room matches 1 run fill 59 207 34 59 210 38 minecraft:sandstone
execute if score #zs room matches 1 run fill 59 205 32 59 206 37 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 59 202 35 59 205 38 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 47 209 20 51 210 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 40 201 20 40 201 20 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 51 208 20 55 208 20 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 47 207 20 48 209 20 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 46 202 20 51 204 20 minecraft:sandstone
execute if score #zs room matches 1 run fill 40 210 50 40 210 50 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 40 201 54 40 203 56 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 40 208 48 40 208 51 minecraft:sandstone
execute if score #zs room matches 1 run fill 40 202 50 40 203 51 minecraft:sandstone
execute if score #zs room matches 1 run fill 40 201 52 40 202 57 minecraft:sandstone
execute if score #zs room matches 1 run fill 59 208 42 59 210 43 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 59 201 54 59 203 56 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 59 206 47 59 206 50 minecraft:sandstone
execute if score #zs room matches 1 run fill 54 204 59 58 206 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 56 204 59 58 207 59 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill 47 208 59 48 208 59 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 1 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 21 58 210 39 minecraft:air
execute if score #zs room matches 1 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 41 210 40 58 210 58 minecraft:air
execute if score #zs room matches 1 run fill 23 201 21 23 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 21 41 201 23 minecraft:red_sand
execute if score #zs room matches 1 run fill 49 201 21 49 201 23 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 24 42 201 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 48 201 24 48 201 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 43 201 25 47 201 25 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 26 28 201 26 minecraft:red_sand
execute if score #zs room matches 1 run fill 26 201 27 28 201 27 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 28 22 201 29 minecraft:red_sand
execute if score #zs room matches 1 run fill 25 201 28 27 201 28 minecraft:red_sand
execute if score #zs room matches 1 run fill 23 201 29 26 201 29 minecraft:red_sand
execute if score #zs room matches 1 run fill 40 201 32 41 201 33 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 33 43 201 34 minecraft:red_sand
execute if score #zs room matches 1 run fill 36 201 34 39 201 34 minecraft:red_sand
execute if score #zs room matches 1 run fill 44 201 34 44 201 37 minecraft:red_sand
execute if score #zs room matches 1 run fill 36 201 35 37 201 35 minecraft:red_sand
execute if score #zs room matches 1 run fill 43 201 35 43 201 35 minecraft:red_sand
execute if score #zs room matches 1 run fill 45 201 36 45 201 37 minecraft:red_sand
execute if score #zs room matches 1 run fill 43 201 37 43 201 37 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 38 42 201 41 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 41 41 201 42 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 47 42 201 48 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 49 42 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 58 41 201 58 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 21 22 201 27 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 202 21 22 202 27 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 21 42 201 23 minecraft:sandstone
execute if score #zs room matches 1 run fill 42 202 21 42 202 23 minecraft:red_sand
execute if score #zs room matches 1 run fill 48 201 21 48 201 23 minecraft:sandstone
execute if score #zs room matches 1 run fill 48 202 21 48 202 23 minecraft:red_sand
execute if score #zs room matches 1 run fill 43 201 23 43 201 24 minecraft:sandstone
execute if score #zs room matches 1 run fill 43 202 23 43 202 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 47 201 23 47 201 24 minecraft:sandstone
execute if score #zs room matches 1 run fill 47 202 23 47 202 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 44 201 24 44 201 24 minecraft:sandstone
execute if score #zs room matches 1 run fill 44 202 24 44 202 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 23 201 26 23 201 26 minecraft:sandstone
execute if score #zs room matches 1 run fill 23 202 26 23 202 26 minecraft:red_sand
execute if score #zs room matches 1 run fill 25 201 27 25 201 27 minecraft:sandstone
execute if score #zs room matches 1 run fill 25 202 27 25 202 27 minecraft:red_sand
execute if score #zs room matches 1 run fill 40 201 34 41 201 39 minecraft:sandstone
execute if score #zs room matches 1 run fill 40 202 34 41 202 39 minecraft:red_sand
execute if score #zs room matches 1 run fill 38 201 35 39 201 38 minecraft:sandstone
execute if score #zs room matches 1 run fill 38 202 35 39 202 38 minecraft:red_sand
execute if score #zs room matches 1 run fill 42 201 35 42 201 37 minecraft:sandstone
execute if score #zs room matches 1 run fill 42 202 35 42 202 37 minecraft:red_sand
execute if score #zs room matches 1 run fill 43 201 36 43 201 36 minecraft:sandstone
execute if score #zs room matches 1 run fill 43 202 36 43 202 36 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 40 41 201 40 minecraft:sandstone
execute if score #zs room matches 1 run fill 41 202 40 41 202 40 minecraft:red_sand
execute if score #zs room matches 1 run fill 41 201 49 41 201 57 minecraft:sandstone
execute if score #zs room matches 1 run fill 41 202 49 41 202 57 minecraft:red_sand
execute if score #zs room matches 1 run fill 43 201 21 47 202 22 minecraft:sandstone
execute if score #zs room matches 1 run fill 43 203 21 47 203 22 minecraft:red_sand
execute if score #zs room matches 1 run fill 44 201 23 44 202 23 minecraft:sandstone
execute if score #zs room matches 1 run fill 44 203 23 44 203 23 minecraft:red_sand
execute if score #zs room matches 1 run fill 52 201 47 53 206 47 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 52 207 47 53 207 47 minecraft:red_sand
execute if score #zs room matches 1 run fill 52 201 48 53 206 48 minecraft:terracotta
execute if score #zs room matches 1 run fill 52 207 48 53 207 48 minecraft:red_sand
execute if score #zs room matches 1 run fill 45 201 23 46 207 23 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 45 208 23 46 208 23 minecraft:red_sand
execute if score #zs room matches 1 run fill 23 201 27 23 207 28 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 23 208 27 23 208 28 minecraft:red_sand
execute if score #zs room matches 1 run fill 29 201 27 29 207 28 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 29 208 27 29 208 28 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 28 30 207 28 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 30 208 28 30 208 28 minecraft:red_sand
execute if score #zs room matches 1 run fill 36 201 36 37 207 38 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 36 208 36 37 208 38 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 38 35 207 38 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 34 208 38 35 208 38 minecraft:red_sand
execute if score #zs room matches 1 run fill 57 201 42 58 207 44 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 57 208 42 58 208 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 56 201 44 56 207 44 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 56 208 44 56 208 44 minecraft:red_sand
execute if score #zs room matches 1 run fill 45 201 24 46 207 24 minecraft:terracotta
execute if score #zs room matches 1 run fill 45 208 24 46 208 24 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 27 24 207 28 minecraft:terracotta
execute if score #zs room matches 1 run fill 24 208 27 24 208 28 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 27 30 207 27 minecraft:terracotta
execute if score #zs room matches 1 run fill 30 208 27 30 208 27 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 36 35 207 37 minecraft:terracotta
execute if score #zs room matches 1 run fill 34 208 36 35 208 37 minecraft:red_sand
execute if score #zs room matches 1 run fill 56 201 40 58 207 41 minecraft:terracotta
execute if score #zs room matches 1 run fill 56 208 40 58 208 41 minecraft:red_sand
execute if score #zs room matches 1 run fill 56 201 42 56 207 43 minecraft:terracotta
execute if score #zs room matches 1 run fill 56 208 42 56 208 43 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 186 31 27 199 39 minecraft:sandstone
execute if score #zs room matches 1 run fill 44 186 39 49 199 48 minecraft:sandstone
execute if score #zs room matches 1 run fill 44 186 47 48 199 50 minecraft:sandstone
execute if score #zs room matches 1 run fill 44 186 52 48 199 59 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 186 32 26 186 38 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 187 32 26 188 38 minecraft:sand
execute if score #zs room matches 1 run fill 21 189 32 26 201 38 minecraft:air
execute if score #zs room matches 1 run fill 45 186 40 48 186 47 minecraft:sandstone
execute if score #zs room matches 1 run fill 45 187 40 48 188 47 minecraft:sand
execute if score #zs room matches 1 run fill 45 189 40 48 201 47 minecraft:air
execute if score #zs room matches 1 run fill 45 186 48 47 186 49 minecraft:sandstone
execute if score #zs room matches 1 run fill 45 187 48 47 188 49 minecraft:sand
execute if score #zs room matches 1 run fill 45 189 48 47 201 49 minecraft:air
execute if score #zs room matches 1 run fill 45 186 53 47 186 58 minecraft:sandstone
execute if score #zs room matches 1 run fill 45 187 53 47 188 58 minecraft:sand
execute if score #zs room matches 2 run fill 45 189 53 47 201 58 minecraft:air
execute if score #zs room matches 3 positioned 44 201 32 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 4 positioned 32 201 26 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 41 203 53 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 6 positioned 34 201 33 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 7 positioned 44 201 41 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 8 positioned 52 201 55 run function rlk:room/prop/sd_rock
execute if score #zs room matches 8 positioned 39 201 23 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 8 positioned 37 201 29 run function rlk:room/prop/sd_palm
execute if score #zs room matches 8 positioned 55 201 27 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 8 positioned 52 201 35 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 8 positioned 29 201 31 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned 43 201 28 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 51 201 36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 46 201 45 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 29 201 30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 50 201 25 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 30 201 25 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 28 201 23 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 55 201 28 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 35 201 28 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 47 201 30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 50 201 48 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 25 202 29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 58 201 50 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 51 201 31 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 58 201 49 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 46 201 53 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 49 201 55 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 50 201 40 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 53 201 31 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 positioned 42 202 55 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 38 201 30 run function rlk:room/prop/sd_bush
execute if score #zs room matches 8 positioned 43 201 52 run function rlk:room/prop/sd_dry
execute if score #zs room matches 8 run setblock 23 209 28 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 29 209 27 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 30 209 27 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 30 209 28 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 35 209 37 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 36 209 36 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 36 209 37 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 37 209 37 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 53 208 48 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 56 209 43 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 56 209 44 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 57 209 40 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 58 209 42 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 58 209 43 minecraft:dead_bush keep
execute if score #zs room matches 8 run setblock 58 209 44 minecraft:dead_bush keep
return 9
