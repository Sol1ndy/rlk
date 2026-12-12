# 구역 건설 (first11_4, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -60 59 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill 40 201 -60 40 214 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 59 201 -60 59 214 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 -60 58 214 -60 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 41 201 -41 58 214 -41 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 41 201 -59 58 213 -42 minecraft:air
execute if score #zs room matches 2 run fill 41 214 -59 58 214 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 208 -47 40 210 -42 minecraft:terracotta
execute if score #zs room matches 2 run fill 40 208 -57 40 209 -53 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 40 204 -53 40 206 -48 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 40 204 -53 40 205 -48 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 40 203 -45 40 203 -42 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 40 203 -48 40 206 -44 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 59 203 -53 59 204 -50 minecraft:sandstone
execute if score #zs room matches 2 run fill 59 214 -54 59 215 -50 minecraft:sandstone
execute if score #zs room matches 2 run fill 59 215 -54 59 215 -49 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 59 208 -54 59 211 -53 minecraft:terracotta
execute if score #zs room matches 2 run fill 59 206 -50 59 208 -49 minecraft:sandstone
execute if score #zs room matches 2 run fill 42 211 -60 46 213 -60 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 49 202 -60 53 202 -60 minecraft:sandstone
execute if score #zs room matches 2 run fill 46 215 -60 51 215 -60 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 40 205 -41 44 205 -41 minecraft:terracotta
execute if score #zs room matches 2 run fill 52 212 -41 54 214 -41 minecraft:sandstone
execute if score #zs room matches 2 run fill 41 211 -41 42 211 -41 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 58 213 -41 58 213 -41 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 46 204 -41 51 206 -41 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill 40 215 -60 40 215 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 215 -60 59 215 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 215 -60 58 215 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 215 -41 58 215 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 215 -59 58 215 -42 minecraft:air
execute if score #zs room matches 3 run fill 41 201 -59 41 204 -42 minecraft:sandstone
execute if score #zs room matches 3 run fill 41 205 -59 41 205 -42 minecraft:red_sand
execute if score #zs room matches 3 run fill 54 201 -59 58 204 -45 minecraft:sandstone
execute if score #zs room matches 3 run fill 54 205 -59 58 205 -45 minecraft:red_sand
execute if score #zs room matches 3 run fill 42 201 -56 45 204 -42 minecraft:sandstone
execute if score #zs room matches 3 run fill 42 205 -56 45 205 -42 minecraft:red_sand
execute if score #zs room matches 3 run fill 53 201 -56 53 204 -46 minecraft:sandstone
execute if score #zs room matches 3 run fill 53 205 -56 53 205 -46 minecraft:red_sand
execute if score #zs room matches 3 run fill 46 201 -54 52 204 -46 minecraft:sandstone
execute if score #zs room matches 4 run fill 46 205 -54 52 205 -46 minecraft:red_sand
execute if score #zs room matches 4 run fill 46 201 -45 48 204 -45 minecraft:sandstone
execute if score #zs room matches 4 run fill 46 205 -45 48 205 -45 minecraft:red_sand
execute if score #zs room matches 4 run fill 46 201 -44 47 204 -42 minecraft:sandstone
execute if score #zs room matches 4 run fill 46 205 -44 47 205 -42 minecraft:red_sand
execute if score #zs room matches 4 run fill 55 201 -44 58 204 -42 minecraft:sandstone
execute if score #zs room matches 4 run fill 55 205 -44 58 205 -42 minecraft:red_sand
execute if score #zs room matches 4 run fill 42 201 -59 43 205 -57 minecraft:sandstone
execute if score #zs room matches 4 run fill 42 206 -59 43 206 -57 minecraft:red_sand
execute if score #zs room matches 4 run fill 44 201 -57 45 205 -57 minecraft:sandstone
execute if score #zs room matches 4 run fill 44 206 -57 45 206 -57 minecraft:red_sand
execute if score #zs room matches 4 run fill 46 201 -56 46 205 -55 minecraft:sandstone
execute if score #zs room matches 4 run fill 46 206 -56 46 206 -55 minecraft:red_sand
execute if score #zs room matches 4 run fill 51 201 -56 52 205 -55 minecraft:sandstone
execute if score #zs room matches 4 run fill 51 206 -56 52 206 -55 minecraft:red_sand
execute if score #zs room matches 4 run fill 47 201 -55 50 205 -55 minecraft:sandstone
execute if score #zs room matches 4 run fill 47 206 -55 50 206 -55 minecraft:red_sand
execute if score #zs room matches 4 run fill 49 201 -45 53 205 -42 minecraft:sandstone
execute if score #zs room matches 4 run fill 49 206 -45 53 206 -42 minecraft:red_sand
execute if score #zs room matches 4 run fill 48 201 -44 48 205 -42 minecraft:sandstone
execute if score #zs room matches 4 run fill 48 206 -44 48 206 -42 minecraft:red_sand
execute if score #zs room matches 4 run fill 54 201 -44 54 205 -42 minecraft:sandstone
execute if score #zs room matches 4 run fill 54 206 -44 54 206 -42 minecraft:red_sand
execute if score #zs room matches 4 run fill 44 201 -59 48 206 -58 minecraft:sandstone
execute if score #zs room matches 4 run fill 44 207 -59 48 207 -58 minecraft:red_sand
execute if score #zs room matches 4 run fill 46 201 -57 46 206 -57 minecraft:sandstone
execute if score #zs room matches 4 run fill 46 207 -57 46 207 -57 minecraft:red_sand
execute if score #zs room matches 4 run fill 49 201 -56 50 206 -56 minecraft:sandstone
execute if score #zs room matches 4 run fill 49 207 -56 50 207 -56 minecraft:red_sand
execute if score #zs room matches 4 run fill 51 201 -59 53 212 -59 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 51 213 -59 53 213 -59 minecraft:red_sand
execute if score #zs room matches 4 run fill 47 201 -57 47 212 -56 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill 47 213 -57 47 213 -56 minecraft:red_sand
execute if score #zs room matches 4 run fill 49 201 -59 50 212 -57 minecraft:terracotta
execute if score #zs room matches 4 run fill 49 213 -59 50 213 -57 minecraft:red_sand
execute if score #zs room matches 4 run fill 51 201 -58 53 212 -57 minecraft:terracotta
execute if score #zs room matches 4 run fill 51 213 -58 53 213 -57 minecraft:red_sand
execute if score #zs room matches 4 run fill 48 201 -57 48 212 -56 minecraft:terracotta
execute if score #zs room matches 4 run fill 48 213 -57 48 213 -56 minecraft:red_sand
execute if score #zs room matches 4 positioned 57 206 -54 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 4 positioned 56 206 -57 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 57 206 -58 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 58 206 -50 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned 56 206 -42 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned 46 206 -49 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 run setblock 47 214 -56 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 48 214 -57 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 49 214 -59 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 50 214 -59 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 50 214 -58 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 51 214 -58 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 52 214 -57 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 53 214 -59 minecraft:dead_bush keep
execute if score #zs room matches 4 run setblock 53 214 -58 minecraft:dead_bush keep
return 5
