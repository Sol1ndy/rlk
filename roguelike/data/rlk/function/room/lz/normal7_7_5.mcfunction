# 구역 건설 (normal7_7, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 40 -41 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 40 -60 214 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 40 -41 214 40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 59 -41 214 59 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -59 201 41 -41 213 58 minecraft:air
execute if score #zs room matches 2 run fill -59 214 41 -41 214 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 20 -21 200 39 minecraft:red_sand
execute if score #zs room matches 2 run fill -40 201 20 -40 214 39 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -21 201 20 -21 214 39 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -39 201 20 -22 214 20 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -39 201 21 -22 213 39 minecraft:air
execute if score #zs room matches 3 run fill -39 214 21 -22 214 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 40 -21 200 59 minecraft:red_sand
execute if score #zs room matches 4 run fill -21 201 40 -21 214 59 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill -40 201 59 -22 214 59 minecraft:smooth_sandstone
execute if score #zs room matches 4 run fill -40 201 40 -22 213 58 minecraft:air
execute if score #zs room matches 4 run fill -40 214 40 -22 214 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -27 205 34 -26 205 35 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill -34 205 44 -32 205 45 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -34 205 46 -31 205 49 minecraft:smooth_sandstone
execute if score #zs room matches 5 run fill -47 205 52 -44 205 54 minecraft:sand
execute if score #zs room matches 5 run fill -25 205 55 -23 205 58 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -60 202 55 -60 205 59 minecraft:sandstone
execute if score #zs room matches 5 run fill -60 213 55 -60 214 59 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -60 203 51 -60 203 51 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -60 203 45 -60 206 48 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -52 213 40 -47 213 40 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -54 206 40 -49 206 40 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -47 213 40 -46 214 40 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -45 202 40 -42 204 40 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -53 204 40 -48 204 40 minecraft:terracotta
execute if score #zs room matches 5 run fill -57 206 59 -52 206 59 minecraft:red_sandstone
execute if score #zs room matches 5 run fill -47 207 59 -43 208 59 minecraft:sandstone
execute if score #zs room matches 5 run fill -48 215 59 -46 215 59 minecraft:red_sandstone
execute if score #zs room matches 5 run fill -50 213 59 -47 215 59 minecraft:sandstone
execute if score #zs room matches 5 run fill -40 212 30 -40 212 35 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -40 210 33 -40 211 38 minecraft:chiseled_sandstone
execute if score #zs room matches 5 run fill -40 205 29 -40 207 30 minecraft:terracotta
execute if score #zs room matches 5 run fill -40 209 36 -40 211 36 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -21 208 35 -21 211 38 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill -21 212 31 -21 214 31 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -21 210 35 -21 210 38 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill -21 204 21 -21 204 26 minecraft:terracotta
execute if score #zs room matches 5 run fill -33 215 20 -30 215 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -29 204 20 -28 206 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -36 208 20 -32 211 20 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -23 211 20 -23 212 20 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill -35 215 20 -30 215 20 minecraft:sandstone
execute if score #zs room matches 5 run fill -31 206 20 -29 207 20 minecraft:terracotta
execute if score #zs room matches 5 run fill -21 201 40 -21 201 45 minecraft:smooth_red_sandstone
execute if score #zs room matches 5 run fill -21 201 46 -21 203 48 minecraft:orange_terracotta
execute if score #zs room matches 5 run fill -21 213 45 -21 214 48 minecraft:sandstone
execute if score #zs room matches 5 run fill -34 209 59 -34 212 59 minecraft:sandstone
execute if score #zs room matches 5 run fill -25 202 59 -24 205 59 minecraft:sandstone
execute if score #zs room matches 5 run fill -28 203 59 -28 203 59 minecraft:cut_sandstone
execute if score #zs room matches 5 run fill -60 215 40 -60 215 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 215 40 -41 215 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 215 59 -41 215 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 215 41 -41 215 58 minecraft:air
execute if score #zs room matches 5 run fill -40 215 20 -40 215 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 215 20 -21 215 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 215 20 -22 215 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 215 21 -22 215 39 minecraft:air
execute if score #zs room matches 5 run fill -21 215 40 -21 215 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 215 59 -22 215 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 215 40 -22 215 58 minecraft:air
execute if score #zs room matches 5 run fill -39 201 21 -22 204 22 minecraft:sandstone
execute if score #zs room matches 5 run fill -39 205 21 -22 205 22 minecraft:red_sand
execute if score #zs room matches 5 run fill -38 201 23 -22 204 27 minecraft:sandstone
execute if score #zs room matches 5 run fill -38 205 23 -22 205 27 minecraft:red_sand
execute if score #zs room matches 5 run fill -39 201 27 -39 204 58 minecraft:sandstone
execute if score #zs room matches 5 run fill -39 205 27 -39 205 58 minecraft:red_sand
execute if score #zs room matches 5 run fill -38 201 28 -38 204 58 minecraft:sandstone
execute if score #zs room matches 5 run fill -38 205 28 -38 205 58 minecraft:red_sand
execute if score #zs room matches 5 run fill -35 201 28 -22 204 29 minecraft:sandstone
execute if score #zs room matches 5 run fill -35 205 28 -22 205 29 minecraft:red_sand
execute if score #zs room matches 5 run fill -37 201 30 -33 204 30 minecraft:sandstone
execute if score #zs room matches 5 run fill -37 205 30 -33 205 30 minecraft:red_sand
execute if score #zs room matches 5 run fill -28 201 30 -22 204 36 minecraft:sandstone
execute if score #zs room matches 5 run fill -28 205 30 -22 205 36 minecraft:red_sand
execute if score #zs room matches 5 run fill -37 201 31 -35 204 31 minecraft:sandstone
execute if score #zs room matches 5 run fill -37 205 31 -35 205 31 minecraft:red_sand
execute if score #zs room matches 5 run fill -37 201 32 -36 204 33 minecraft:sandstone
execute if score #zs room matches 5 run fill -37 205 32 -36 205 33 minecraft:red_sand
execute if score #zs room matches 5 run fill -37 201 34 -37 204 58 minecraft:sandstone
execute if score #zs room matches 5 run fill -37 205 34 -37 205 58 minecraft:red_sand
execute if score #zs room matches 5 run fill -36 201 39 -36 204 58 minecraft:sandstone
execute if score #zs room matches 5 run fill -36 205 39 -36 205 58 minecraft:red_sand
execute if score #zs room matches 5 run fill -40 201 40 -40 204 58 minecraft:sandstone
execute if score #zs room matches 5 run fill -40 205 40 -40 205 58 minecraft:red_sand
execute if score #zs room matches 5 run fill -59 201 41 -52 204 58 minecraft:sandstone
execute if score #zs room matches 5 run fill -59 205 41 -52 205 58 minecraft:red_sand
execute if score #zs room matches 5 run fill -35 201 41 -35 204 58 minecraft:sandstone
execute if score #zs room matches 5 run fill -35 205 41 -35 205 58 minecraft:red_sand
execute if score #zs room matches 5 run fill -34 201 44 -31 204 57 minecraft:sandstone
execute if score #zs room matches 5 run fill -34 205 44 -31 205 57 minecraft:red_sand
execute if score #zs room matches 5 run fill -51 201 46 -51 204 58 minecraft:sandstone
execute if score #zs room matches 5 run fill -51 205 46 -51 205 58 minecraft:red_sand
execute if score #zs room matches 5 run fill -41 201 46 -41 204 58 minecraft:sandstone
execute if score #zs room matches 5 run fill -41 205 46 -41 205 58 minecraft:red_sand
execute if score #zs room matches 5 run fill -30 201 46 -26 204 57 minecraft:sandstone
execute if score #zs room matches 5 run fill -30 205 46 -26 205 57 minecraft:red_sand
execute if score #zs room matches 5 run fill -50 201 47 -50 204 58 minecraft:sandstone
execute if score #zs room matches 5 run fill -50 205 47 -50 205 58 minecraft:red_sand
execute if score #zs room matches 5 run fill -42 201 47 -42 204 58 minecraft:sandstone
execute if score #zs room matches 5 run fill -42 205 47 -42 205 58 minecraft:red_sand
execute if score #zs room matches 5 run fill -25 201 47 -23 204 58 minecraft:sandstone
execute if score #zs room matches 5 run fill -25 205 47 -23 205 58 minecraft:red_sand
execute if score #zs room matches 5 run fill -49 201 48 -43 204 58 minecraft:sandstone
execute if score #zs room matches 6 run fill -49 205 48 -43 205 58 minecraft:red_sand
execute if score #zs room matches 7 run fill -22 201 49 -22 204 58 minecraft:sandstone
execute if score #zs room matches 8 run fill -22 205 49 -22 205 58 minecraft:red_sand
execute if score #zs room matches 9 run fill -34 201 58 -32 204 58 minecraft:sandstone
execute if score #zs room matches 9 run fill -34 205 58 -32 205 58 minecraft:red_sand
execute if score #zs room matches 9 run fill -28 201 58 -26 204 58 minecraft:sandstone
execute if score #zs room matches 9 run fill -28 205 58 -26 205 58 minecraft:red_sand
execute if score #zs room matches 9 run fill -32 201 30 -29 205 31 minecraft:sandstone
execute if score #zs room matches 9 run fill -32 206 30 -29 206 31 minecraft:red_sand
execute if score #zs room matches 9 run fill -34 201 31 -33 205 31 minecraft:sandstone
execute if score #zs room matches 9 run fill -34 206 31 -33 206 31 minecraft:red_sand
execute if score #zs room matches 9 run fill -35 201 32 -34 205 34 minecraft:sandstone
execute if score #zs room matches 9 run fill -35 206 32 -34 206 34 minecraft:red_sand
execute if score #zs room matches 9 run fill -29 201 32 -29 205 36 minecraft:sandstone
execute if score #zs room matches 9 run fill -29 206 32 -29 206 36 minecraft:red_sand
execute if score #zs room matches 9 run fill -36 201 34 -36 205 38 minecraft:sandstone
execute if score #zs room matches 9 run fill -36 206 34 -36 206 38 minecraft:red_sand
execute if score #zs room matches 9 run fill -35 201 35 -35 205 40 minecraft:sandstone
execute if score #zs room matches 9 run fill -35 206 35 -35 206 40 minecraft:red_sand
execute if score #zs room matches 9 run fill -28 201 37 -22 205 37 minecraft:sandstone
execute if score #zs room matches 9 run fill -28 206 37 -22 206 37 minecraft:red_sand
execute if score #zs room matches 9 run fill -34 201 38 -34 205 39 minecraft:sandstone
execute if score #zs room matches 9 run fill -34 206 38 -34 206 39 minecraft:red_sand
execute if score #zs room matches 9 run fill -26 201 38 -25 205 38 minecraft:sandstone
execute if score #zs room matches 9 run fill -26 206 38 -25 206 38 minecraft:red_sand
execute if score #zs room matches 9 run fill -26 201 39 -26 205 39 minecraft:sandstone
execute if score #zs room matches 9 run fill -26 206 39 -26 206 39 minecraft:red_sand
execute if score #zs room matches 9 run fill -27 201 40 -27 205 45 minecraft:sandstone
execute if score #zs room matches 9 run fill -27 206 40 -27 206 45 minecraft:red_sand
execute if score #zs room matches 9 run fill -51 201 41 -51 205 45 minecraft:sandstone
execute if score #zs room matches 9 run fill -51 206 41 -51 206 45 minecraft:red_sand
execute if score #zs room matches 9 run fill -41 201 41 -41 205 45 minecraft:sandstone
execute if score #zs room matches 9 run fill -41 206 41 -41 206 45 minecraft:red_sand
execute if score #zs room matches 9 run fill -50 201 45 -50 205 46 minecraft:sandstone
execute if score #zs room matches 9 run fill -50 206 45 -50 206 46 minecraft:red_sand
execute if score #zs room matches 9 run fill -42 201 45 -42 205 46 minecraft:sandstone
execute if score #zs room matches 9 run fill -42 206 45 -42 206 46 minecraft:red_sand
execute if score #zs room matches 9 run fill -30 201 45 -28 205 45 minecraft:sandstone
execute if score #zs room matches 9 run fill -30 206 45 -28 206 45 minecraft:red_sand
execute if score #zs room matches 9 run fill -26 201 45 -26 205 45 minecraft:sandstone
execute if score #zs room matches 9 run fill -26 206 45 -26 206 45 minecraft:red_sand
execute if score #zs room matches 9 run fill -49 201 46 -49 205 47 minecraft:sandstone
execute if score #zs room matches 9 run fill -49 206 46 -49 206 47 minecraft:red_sand
execute if score #zs room matches 9 run fill -43 201 46 -43 205 47 minecraft:sandstone
execute if score #zs room matches 9 run fill -43 206 46 -43 206 47 minecraft:red_sand
execute if score #zs room matches 9 run fill -25 201 46 -23 205 46 minecraft:sandstone
execute if score #zs room matches 9 run fill -25 206 46 -23 206 46 minecraft:red_sand
execute if score #zs room matches 9 run fill -48 201 47 -46 205 47 minecraft:sandstone
execute if score #zs room matches 9 run fill -48 206 47 -46 206 47 minecraft:red_sand
execute if score #zs room matches 9 run fill -22 201 47 -22 205 48 minecraft:sandstone
execute if score #zs room matches 9 run fill -22 206 47 -22 206 48 minecraft:red_sand
execute if score #zs room matches 9 run fill -31 201 32 -30 206 39 minecraft:sandstone
execute if score #zs room matches 9 run fill -31 207 32 -30 207 39 minecraft:red_sand
execute if score #zs room matches 9 run fill -33 201 34 -32 206 39 minecraft:sandstone
execute if score #zs room matches 9 run fill -33 207 34 -32 207 39 minecraft:red_sand
execute if score #zs room matches 9 run fill -34 201 35 -34 206 37 minecraft:sandstone
execute if score #zs room matches 9 run fill -34 207 35 -34 207 37 minecraft:red_sand
execute if score #zs room matches 9 run fill -29 201 37 -29 206 39 minecraft:sandstone
execute if score #zs room matches 9 run fill -29 207 37 -29 207 39 minecraft:red_sand
execute if score #zs room matches 9 run fill -28 201 38 -27 206 39 minecraft:sandstone
execute if score #zs room matches 9 run fill -28 207 38 -27 207 39 minecraft:red_sand
execute if score #zs room matches 9 run fill -24 201 38 -22 206 45 minecraft:sandstone
execute if score #zs room matches 9 run fill -24 207 38 -22 207 45 minecraft:red_sand
execute if score #zs room matches 9 run fill -25 201 39 -25 206 45 minecraft:sandstone
execute if score #zs room matches 10 run fill -25 207 39 -25 207 45 minecraft:red_sand
execute if score #zs room matches 10 run fill -26 201 40 -26 206 44 minecraft:sandstone
execute if score #zs room matches 10 run fill -26 207 40 -26 207 44 minecraft:red_sand
execute if score #zs room matches 10 run fill -50 201 41 -49 206 41 minecraft:sandstone
execute if score #zs room matches 10 run fill -50 207 41 -49 207 41 minecraft:red_sand
execute if score #zs room matches 10 run fill -43 201 41 -42 206 41 minecraft:sandstone
execute if score #zs room matches 10 run fill -43 207 41 -42 207 41 minecraft:red_sand
execute if score #zs room matches 10 run fill -50 201 42 -50 206 44 minecraft:sandstone
execute if score #zs room matches 10 run fill -50 207 42 -50 207 44 minecraft:red_sand
execute if score #zs room matches 10 run fill -42 201 42 -42 206 44 minecraft:sandstone
execute if score #zs room matches 10 run fill -42 207 42 -42 207 44 minecraft:red_sand
execute if score #zs room matches 10 run fill -49 201 43 -49 206 45 minecraft:sandstone
execute if score #zs room matches 10 run fill -49 207 43 -49 207 45 minecraft:red_sand
execute if score #zs room matches 10 run fill -43 201 43 -43 206 45 minecraft:sandstone
execute if score #zs room matches 10 run fill -43 207 43 -43 207 45 minecraft:red_sand
execute if score #zs room matches 10 run fill -29 201 44 -28 206 44 minecraft:sandstone
execute if score #zs room matches 10 run fill -29 207 44 -28 207 44 minecraft:red_sand
execute if score #zs room matches 10 run fill -48 201 45 -47 206 46 minecraft:sandstone
execute if score #zs room matches 10 run fill -48 207 45 -47 207 46 minecraft:red_sand
execute if score #zs room matches 10 run fill -45 201 45 -44 206 45 minecraft:sandstone
execute if score #zs room matches 10 run fill -45 207 45 -44 207 45 minecraft:red_sand
execute if score #zs room matches 10 run fill -46 201 46 -46 206 46 minecraft:sandstone
execute if score #zs room matches 10 run fill -46 207 46 -46 207 46 minecraft:red_sand
execute if score #zs room matches 10 run fill -22 201 46 -22 206 46 minecraft:sandstone
execute if score #zs room matches 10 run fill -22 207 46 -22 207 46 minecraft:red_sand
execute if score #zs room matches 10 run fill -30 201 44 -30 206 44 minecraft:smooth_red_sandstone
execute if score #zs room matches 10 run fill -30 207 44 -30 207 44 minecraft:red_sand
execute if score #zs room matches 10 run fill -48 201 41 -44 207 44 minecraft:sandstone
execute if score #zs room matches 10 run fill -48 208 41 -44 208 44 minecraft:red_sand
execute if score #zs room matches 10 run fill -49 201 42 -49 207 42 minecraft:sandstone
execute if score #zs room matches 10 run fill -49 208 42 -49 208 42 minecraft:red_sand
execute if score #zs room matches 10 run fill -43 201 42 -43 207 42 minecraft:sandstone
execute if score #zs room matches 10 run fill -43 208 42 -43 208 42 minecraft:red_sand
execute if score #zs room matches 10 run fill -46 201 45 -46 207 45 minecraft:sandstone
execute if score #zs room matches 10 run fill -46 208 45 -46 208 45 minecraft:red_sand
execute if score #zs room matches 10 run fill -34 201 40 -34 207 41 minecraft:smooth_red_sandstone
execute if score #zs room matches 10 run fill -34 208 40 -34 208 41 minecraft:red_sand
execute if score #zs room matches 10 run fill -30 201 40 -28 207 41 minecraft:smooth_red_sandstone
execute if score #zs room matches 10 run fill -30 208 40 -28 208 41 minecraft:red_sand
execute if score #zs room matches 10 run fill -33 201 40 -31 207 43 minecraft:terracotta
execute if score #zs room matches 10 run fill -33 208 40 -31 208 43 minecraft:red_sand
execute if score #zs room matches 10 run fill -34 201 42 -34 207 43 minecraft:terracotta
execute if score #zs room matches 10 run fill -34 208 42 -34 208 43 minecraft:red_sand
execute if score #zs room matches 10 run fill -30 201 42 -28 207 43 minecraft:terracotta
execute if score #zs room matches 10 run fill -30 208 42 -28 208 43 minecraft:red_sand
execute if score #zs room matches 10 run fill -39 201 23 -39 211 25 minecraft:smooth_red_sandstone
execute if score #zs room matches 10 run fill -39 212 23 -39 212 25 minecraft:red_sand
execute if score #zs room matches 10 run fill -31 201 58 -29 211 58 minecraft:smooth_red_sandstone
execute if score #zs room matches 10 run fill -31 212 58 -29 212 58 minecraft:red_sand
execute if score #zs room matches 10 run fill -39 201 26 -39 211 26 minecraft:terracotta
execute if score #zs room matches 10 run fill -39 212 26 -39 212 26 minecraft:red_sand
execute if score #zs room matches 10 run fill -37 201 28 -37 212 29 minecraft:smooth_red_sandstone
execute if score #zs room matches 10 run fill -37 213 28 -37 213 29 minecraft:red_sand
execute if score #zs room matches 10 run fill -45 201 46 -44 212 47 minecraft:smooth_red_sandstone
execute if score #zs room matches 10 run fill -45 213 46 -44 213 47 minecraft:red_sand
execute if score #zs room matches 10 run fill -36 201 28 -36 212 29 minecraft:terracotta
execute if score #zs room matches 10 run fill -36 213 28 -36 213 29 minecraft:red_sand
execute if score #zs room matches 10 run fill -33 201 32 -32 212 33 minecraft:terracotta
execute if score #zs room matches 10 run fill -33 213 32 -32 213 33 minecraft:red_sand
execute if score #zs room matches 10 positioned -53 206 45 run function rlk:room/prop/sd_rock
execute if score #zs room matches 10 positioned -27 206 35 run function rlk:room/prop/sd_rock
execute if score #zs room matches 10 positioned -37 206 44 run function rlk:room/prop/sd_rock
execute if score #zs room matches 10 positioned -54 206 55 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -57 206 54 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -34 208 37 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -23 206 51 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -45 208 45 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -31 206 55 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -39 206 54 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -51 206 47 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -30 208 35 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -50 206 48 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -25 208 44 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -35 206 27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -51 206 55 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -25 206 24 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -47 206 54 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -24 206 56 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 positioned -29 206 48 run function rlk:room/prop/sd_dry
execute if score #zs room matches 10 positioned -34 208 36 run function rlk:room/prop/sd_bush
execute if score #zs room matches 10 run setblock -44 214 46 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -39 213 23 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -39 213 24 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -39 213 25 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -33 214 32 minecraft:dead_bush keep
execute if score #zs room matches 10 run setblock -32 214 33 minecraft:dead_bush keep
execute if score #zs room matches 11 positioned -32 206 55 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 11 positioned -49 208 41 run function rlk:room/prop/sd_obelisk
return 11
