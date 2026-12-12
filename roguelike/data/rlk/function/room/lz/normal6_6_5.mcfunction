# 구역 건설 (normal6_6, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 40 201 -20 40 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 -20 58 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 -1 58 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 41 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 50 200 -17 54 200 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill 46 200 -8 49 200 -7 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 51 200 -17 52 200 -15 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 40 201 -20 40 201 -18 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 40 204 -13 40 204 -12 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 40 202 -6 40 203 -5 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 59 210 -10 59 210 -5 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 59 202 -8 59 204 -3 minecraft:sandstone
execute if score #zs room matches 2 run fill 59 209 -4 59 209 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 52 207 -20 53 209 -20 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 41 203 -20 44 204 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 45 204 -20 48 205 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 45 201 -20 46 201 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill 54 201 -20 55 202 -20 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 46 205 -20 46 208 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill 43 209 -1 48 210 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 53 206 -1 57 207 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill 40 202 -1 43 202 -1 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 57 201 -12 58 201 -12 minecraft:red_sand
execute if score #zs room matches 2 run fill 55 201 -11 56 201 -10 minecraft:red_sand
execute if score #zs room matches 2 run fill 55 201 -9 55 201 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill 54 201 -5 54 201 -4 minecraft:red_sand
execute if score #zs room matches 2 run fill 56 201 -4 56 201 -3 minecraft:red_sand
execute if score #zs room matches 2 run fill 57 201 -3 58 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 56 201 -9 56 201 -5 minecraft:sandstone
execute if score #zs room matches 2 run fill 56 202 -9 56 202 -5 minecraft:red_sand
execute if score #zs room matches 2 run fill 57 201 -8 58 201 -4 minecraft:sandstone
execute if score #zs room matches 2 run fill 57 202 -8 58 202 -4 minecraft:red_sand
execute if score #zs room matches 2 run fill 57 201 -11 58 207 -9 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 57 208 -11 58 208 -9 minecraft:red_sand
execute if score #zs room matches 2 positioned 49 201 -4 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned 44 201 -7 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned 43 201 -11 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned 41 201 -4 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 47 201 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 58 201 -17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 49 201 -6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 51 201 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 52 201 -10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 run setblock 57 209 -11 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 58 209 -9 minecraft:dead_bush keep
return 3
