# 구역 건설 (normal26_4, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 0 19 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 19 19 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 1 19 208 18 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 19 209 18 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 0 39 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 20 201 19 39 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 20 201 1 39 208 18 minecraft:air
execute if score #zs room matches 1 run fill 20 209 1 39 209 18 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 40 200 0 59 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 59 201 0 59 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 0 58 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 19 58 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 40 201 1 58 208 18 minecraft:air
execute if score #zs room matches 1 run fill 40 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 6 200 16 8 200 18 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 33 200 12 35 200 15 minecraft:sand
execute if score #zs room matches 1 run fill 44 200 17 48 200 18 minecraft:sand
execute if score #zs room matches 1 run fill 47 200 13 49 200 14 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 44 200 7 48 200 8 minecraft:sand
execute if score #zs room matches 1 run fill 0 201 2 0 204 7 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 0 204 8 0 207 11 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 0 202 11 0 204 12 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 208 10 0 209 10 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 6 202 0 8 205 0 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 13 207 0 17 210 0 minecraft:terracotta
execute if score #zs room matches 1 run fill 1 204 0 4 205 0 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 8 202 0 8 202 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 7 209 19 12 210 19 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 5 205 19 8 208 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 13 201 19 16 202 19 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 11 203 19 15 203 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 34 201 0 35 201 0 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 25 201 0 29 201 0 minecraft:sandstone
execute if score #zs room matches 1 run fill 33 210 0 35 210 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 25 202 0 26 205 0 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 33 201 0 33 203 0 minecraft:terracotta
execute if score #zs room matches 1 run fill 21 203 19 22 204 19 minecraft:terracotta
execute if score #zs room matches 1 run fill 29 210 19 34 210 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 32 207 19 37 208 19 minecraft:terracotta
execute if score #zs room matches 1 run fill 21 201 19 23 201 19 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 33 201 19 33 202 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 59 210 2 59 210 7 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 59 209 8 59 210 12 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 59 205 9 59 205 13 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 59 203 14 59 203 18 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 59 209 2 59 210 7 minecraft:sandstone
execute if score #zs room matches 1 run fill 59 204 12 59 206 14 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 45 208 0 50 209 0 minecraft:sandstone
execute if score #zs room matches 1 run fill 41 201 0 42 201 0 minecraft:terracotta
execute if score #zs room matches 1 run fill 49 204 0 54 204 0 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 47 208 0 51 210 0 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 47 204 0 52 207 0 minecraft:terracotta
execute if score #zs room matches 1 run fill 49 210 0 54 210 0 minecraft:sandstone
execute if score #zs room matches 1 run fill 40 206 19 44 208 19 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 49 207 19 51 210 19 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 40 201 19 45 201 19 minecraft:sandstone
execute if score #zs room matches 1 run fill 45 208 19 46 210 19 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill 45 208 19 48 210 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 53 207 19 56 209 19 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 19 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 1 19 210 18 minecraft:air
execute if score #zs room matches 1 run fill 20 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 20 210 19 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 20 210 1 39 210 18 minecraft:air
execute if score #zs room matches 1 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 40 210 1 58 210 18 minecraft:air
execute if score #zs room matches 1 run fill 23 201 1 24 201 5 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 1 35 201 1 minecraft:red_sand
execute if score #zs room matches 1 run fill 34 201 2 35 201 5 minecraft:red_sand
execute if score #zs room matches 1 run fill 16 201 5 19 201 6 minecraft:red_sand
execute if score #zs room matches 1 run fill 25 201 5 33 201 5 minecraft:red_sand
execute if score #zs room matches 1 run fill 13 201 6 15 201 7 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 6 21 201 8 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 6 25 201 7 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 7 12 201 8 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 201 7 19 201 7 minecraft:red_sand
execute if score #zs room matches 1 run fill 22 201 7 22 201 18 minecraft:red_sand
execute if score #zs room matches 1 run fill 25 201 8 25 201 8 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 9 11 201 11 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 9 21 201 9 minecraft:red_sand
execute if score #zs room matches 1 run fill 23 201 9 23 201 18 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 11 18 201 11 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 201 12 19 201 18 minecraft:red_sand
execute if score #zs room matches 1 run fill 24 201 12 24 201 12 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 13 21 201 18 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 14 20 201 18 minecraft:red_sand
execute if score #zs room matches 1 run fill 51 201 17 57 201 17 minecraft:red_sand
execute if score #zs room matches 1 run fill 51 201 18 51 201 18 minecraft:red_sand
execute if score #zs room matches 1 run fill 57 201 18 57 201 18 minecraft:red_sand
execute if score #zs room matches 1 run fill 30 201 1 32 201 4 minecraft:sandstone
execute if score #zs room matches 1 run fill 30 202 1 32 202 4 minecraft:red_sand
execute if score #zs room matches 1 run fill 33 201 2 33 201 4 minecraft:sandstone
execute if score #zs room matches 1 run fill 33 202 2 33 202 4 minecraft:red_sand
execute if score #zs room matches 1 run fill 25 201 4 29 201 4 minecraft:sandstone
execute if score #zs room matches 1 run fill 25 202 4 29 202 4 minecraft:red_sand
execute if score #zs room matches 1 run fill 16 201 7 18 201 10 minecraft:sandstone
execute if score #zs room matches 1 run fill 16 202 7 18 202 10 minecraft:red_sand
execute if score #zs room matches 1 run fill 15 201 8 15 201 10 minecraft:sandstone
execute if score #zs room matches 1 run fill 15 202 8 15 202 10 minecraft:red_sand
execute if score #zs room matches 1 run fill 19 201 8 19 201 11 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 202 8 19 202 11 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 9 20 201 13 minecraft:sandstone
execute if score #zs room matches 1 run fill 20 202 9 20 202 13 minecraft:red_sand
execute if score #zs room matches 1 run fill 14 201 10 14 201 10 minecraft:sandstone
execute if score #zs room matches 1 run fill 14 202 10 14 202 10 minecraft:red_sand
execute if score #zs room matches 1 run fill 21 201 10 21 201 12 minecraft:sandstone
execute if score #zs room matches 1 run fill 21 202 10 21 202 12 minecraft:red_sand
execute if score #zs room matches 1 run fill 52 201 18 56 201 18 minecraft:sandstone
execute if score #zs room matches 1 run fill 52 202 18 56 202 18 minecraft:red_sand
execute if score #zs room matches 1 run fill 25 201 1 26 207 1 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 25 208 1 26 208 1 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 2 29 207 3 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 27 208 2 29 208 3 minecraft:red_sand
execute if score #zs room matches 1 run fill 27 201 1 29 207 1 minecraft:terracotta
execute if score #zs room matches 1 run fill 27 208 1 29 208 1 minecraft:red_sand
execute if score #zs room matches 1 run fill 25 201 2 26 207 3 minecraft:terracotta
execute if score #zs room matches 1 run fill 25 208 2 26 208 3 minecraft:red_sand
execute if score #zs room matches 1 run fill 13 201 8 14 207 9 minecraft:terracotta
execute if score #zs room matches 1 run fill 13 208 8 14 208 9 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 9 12 207 10 minecraft:terracotta
execute if score #zs room matches 1 run fill 12 208 9 12 208 10 minecraft:red_sand
execute if score #zs room matches 1 run fill 13 201 10 13 207 10 minecraft:terracotta
execute if score #zs room matches 1 run fill 13 208 10 13 208 10 minecraft:red_sand
execute if score #zs room matches 1 run fill 39 186 2 46 199 8 minecraft:sandstone
execute if score #zs room matches 1 run fill 48 186 2 59 199 8 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 186 8 8 199 19 minecraft:sandstone
execute if score #zs room matches 1 run fill 39 186 10 50 199 15 minecraft:sandstone
execute if score #zs room matches 1 run fill 40 186 3 45 186 7 minecraft:sandstone
execute if score #zs room matches 1 run fill 40 187 3 45 188 7 minecraft:sand
execute if score #zs room matches 1 run fill 40 189 3 45 201 7 minecraft:air
execute if score #zs room matches 1 run fill 49 186 3 58 186 7 minecraft:sandstone
execute if score #zs room matches 1 run fill 49 187 3 58 188 7 minecraft:sand
execute if score #zs room matches 1 run fill 49 189 3 58 201 7 minecraft:air
execute if score #zs room matches 1 run fill 4 186 9 7 186 18 minecraft:sandstone
execute if score #zs room matches 1 run fill 4 187 9 7 188 18 minecraft:sand
execute if score #zs room matches 1 run fill 4 189 9 7 201 18 minecraft:air
execute if score #zs room matches 1 run fill 40 186 11 49 186 14 minecraft:sandstone
execute if score #zs room matches 1 run fill 40 187 11 49 188 14 minecraft:sand
execute if score #zs room matches 2 run fill 40 189 11 49 201 14 minecraft:air
execute if score #zs room matches 3 positioned 23 202 14 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 4 positioned 34 202 3 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned 24 201 10 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 6 positioned 54 201 16 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 7 positioned 36 201 7 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned 18 202 6 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned 58 201 16 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 10 positioned 36 201 1 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 10 positioned 1 201 13 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 10 positioned 10 201 15 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 10 positioned 1 201 3 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 10 positioned 24 202 6 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 10 positioned 39 201 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 5 201 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 9 201 16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 26 201 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 57 201 1 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 44 201 15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 31 201 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 14 201 4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 33 201 15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 3 201 7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 53 201 2 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 56 201 10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 57 201 2 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 39 201 6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 36 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 48 201 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 4 201 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 58 201 9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned 39 201 6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned 26 201 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 run setblock 12 209 10 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 14 209 9 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 26 209 1 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 27 209 2 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock 29 209 3 minecraft:dead_bush keep
return 11
