# 구역 건설 (levelup8_7, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -40 39 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 21 201 -21 39 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 21 201 -39 39 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -39 39 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 -40 59 200 -21 minecraft:red_sand
execute if score #zs room matches 2 run fill 59 201 -40 59 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 40 201 -40 58 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 40 201 -21 58 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill 40 201 -39 58 208 -22 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -39 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 37 200 -31 39 200 -30 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 30 200 -31 31 200 -30 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill 29 200 -33 33 200 -31 minecraft:sand
execute if score #zs room matches 3 run fill 41 200 -36 44 200 -35 minecraft:sand
execute if score #zs room matches 3 run fill 20 210 -39 20 210 -35 minecraft:sandstone
execute if score #zs room matches 3 run fill 20 205 -32 20 206 -30 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 20 201 -30 20 202 -27 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill 27 201 -40 32 201 -40 minecraft:red_sandstone
execute if score #zs room matches 3 run fill 30 202 -40 34 204 -40 minecraft:terracotta
execute if score #zs room matches 3 run fill 26 208 -40 28 210 -40 minecraft:sandstone
execute if score #zs room matches 4 run fill 24 208 -40 24 210 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 31 206 -21 35 208 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 59 210 -28 59 210 -27 minecraft:sandstone
execute if score #zs room matches 4 run fill 59 207 -24 59 208 -21 minecraft:sandstone
execute if score #zs room matches 4 run fill 59 203 -27 59 204 -24 minecraft:red_sandstone
execute if score #zs room matches 4 run fill 59 204 -28 59 206 -25 minecraft:terracotta
execute if score #zs room matches 4 run fill 43 210 -40 47 210 -40 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill 46 203 -40 49 205 -40 minecraft:chiseled_sandstone
execute if score #zs room matches 4 run fill 46 201 -21 51 202 -21 minecraft:sandstone
execute if score #zs room matches 4 run fill 44 209 -21 46 210 -21 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 48 208 -21 50 208 -21 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill 50 204 -21 51 207 -21 minecraft:terracotta
execute if score #zs room matches 4 run fill 45 205 -21 47 206 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 39 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -21 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -39 39 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -39 58 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 51 201 -34 51 201 -30 minecraft:red_sand
execute if score #zs room matches 4 run fill 50 201 -33 50 201 -32 minecraft:red_sand
execute if score #zs room matches 4 run fill 49 201 -32 49 201 -26 minecraft:red_sand
execute if score #zs room matches 4 run fill 48 201 -31 48 201 -27 minecraft:red_sand
execute if score #zs room matches 4 run fill 52 201 -29 58 201 -29 minecraft:red_sand
execute if score #zs room matches 4 run fill 32 201 -28 32 201 -27 minecraft:red_sand
execute if score #zs room matches 4 run fill 57 201 -28 58 201 -27 minecraft:red_sand
execute if score #zs room matches 4 run fill 30 201 -27 30 201 -27 minecraft:red_sand
execute if score #zs room matches 4 run fill 29 201 -26 29 201 -22 minecraft:red_sand
execute if score #zs room matches 4 run fill 33 201 -26 35 201 -26 minecraft:red_sand
execute if score #zs room matches 4 run fill 45 201 -26 46 201 -23 minecraft:red_sand
execute if score #zs room matches 4 run fill 50 201 -26 50 201 -25 minecraft:red_sand
execute if score #zs room matches 4 run fill 56 201 -26 57 201 -26 minecraft:red_sand
execute if score #zs room matches 4 run fill 36 201 -25 44 201 -25 minecraft:red_sand
execute if score #zs room matches 4 run fill 51 201 -25 56 201 -25 minecraft:red_sand
execute if score #zs room matches 4 run fill 37 201 -24 37 201 -22 minecraft:red_sand
execute if score #zs room matches 4 run fill 47 201 -24 47 201 -24 minecraft:red_sand
execute if score #zs room matches 4 run fill 51 201 -24 55 201 -24 minecraft:red_sand
execute if score #zs room matches 4 run fill 50 201 -31 50 201 -27 minecraft:sandstone
execute if score #zs room matches 4 run fill 50 202 -31 50 202 -27 minecraft:red_sand
execute if score #zs room matches 4 run fill 51 201 -29 51 201 -29 minecraft:sandstone
execute if score #zs room matches 4 run fill 51 202 -29 51 202 -29 minecraft:red_sand
execute if score #zs room matches 4 run fill 53 201 -28 56 201 -27 minecraft:sandstone
execute if score #zs room matches 4 run fill 53 202 -28 56 202 -27 minecraft:red_sand
execute if score #zs room matches 4 run fill 31 201 -27 31 201 -26 minecraft:sandstone
execute if score #zs room matches 4 run fill 31 202 -27 31 202 -26 minecraft:red_sand
execute if score #zs room matches 4 run fill 30 201 -26 30 201 -22 minecraft:sandstone
execute if score #zs room matches 4 run fill 30 202 -26 30 202 -22 minecraft:red_sand
execute if score #zs room matches 4 run fill 32 201 -26 32 201 -26 minecraft:sandstone
execute if score #zs room matches 4 run fill 32 202 -26 32 202 -26 minecraft:red_sand
execute if score #zs room matches 4 run fill 51 201 -26 55 201 -26 minecraft:sandstone
execute if score #zs room matches 4 run fill 51 202 -26 55 202 -26 minecraft:red_sand
execute if score #zs room matches 4 run fill 33 201 -25 35 201 -25 minecraft:sandstone
execute if score #zs room matches 4 run fill 33 202 -25 35 202 -25 minecraft:red_sand
execute if score #zs room matches 4 run fill 36 201 -24 36 201 -22 minecraft:sandstone
execute if score #zs room matches 4 run fill 36 202 -24 36 202 -22 minecraft:red_sand
execute if score #zs room matches 4 run fill 38 201 -24 44 201 -22 minecraft:sandstone
execute if score #zs room matches 4 run fill 38 202 -24 44 202 -22 minecraft:red_sand
execute if score #zs room matches 4 run fill 31 201 -22 31 201 -22 minecraft:sandstone
execute if score #zs room matches 4 run fill 31 202 -22 31 202 -22 minecraft:red_sand
execute if score #zs room matches 4 run fill 35 201 -22 35 201 -22 minecraft:sandstone
execute if score #zs room matches 4 run fill 35 202 -22 35 202 -22 minecraft:red_sand
execute if score #zs room matches 4 run fill 31 201 -25 32 202 -23 minecraft:sandstone
execute if score #zs room matches 4 run fill 31 203 -25 32 203 -23 minecraft:red_sand
execute if score #zs room matches 4 run fill 33 201 -24 35 202 -23 minecraft:sandstone
execute if score #zs room matches 4 run fill 33 203 -24 35 203 -23 minecraft:red_sand
execute if score #zs room matches 4 run fill 32 201 -22 34 202 -22 minecraft:sandstone
execute if score #zs room matches 4 run fill 32 203 -22 34 203 -22 minecraft:red_sand
execute if score #zs room matches 4 run fill 27 201 -34 28 207 -33 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 27 208 -34 28 208 -33 minecraft:red_sand
execute if score #zs room matches 4 run fill 30 201 -29 31 207 -28 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 30 208 -29 31 208 -28 minecraft:red_sand
execute if score #zs room matches 4 run fill 51 201 -28 52 207 -27 minecraft:terracotta
execute if score #zs room matches 4 run fill 51 208 -28 52 208 -27 minecraft:red_sand
execute if score #zs room matches 4 run fill 45 201 -22 47 207 -22 minecraft:terracotta
execute if score #zs room matches 4 run fill 45 208 -22 47 208 -22 minecraft:red_sand
execute if score #zs room matches 4 positioned 34 201 -36 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 4 positioned 46 201 -36 run function rlk:room/prop/sd_palm
execute if score #zs room matches 4 positioned 39 202 -25 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 4 positioned 31 201 -36 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 4 positioned 36 201 -36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 28 201 -38 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 56 202 -29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 33 201 -36 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 42 203 -22 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 32 204 -23 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 25 201 -35 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned 54 201 -32 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 41 203 -24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 37 201 -27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 38 201 -36 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned 41 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 23 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 run setblock 27 209 -34 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 28 209 -34 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 31 209 -29 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 45 209 -22 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 51 209 -27 minecraft:dead_bush keep
return 5
