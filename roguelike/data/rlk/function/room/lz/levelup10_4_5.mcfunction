# 구역 건설 (levelup10_4, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill 40 201 -20 40 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 -20 58 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 -1 58 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 41 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 206 -6 40 208 -4 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 40 209 -10 40 210 -5 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 40 201 -7 40 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 59 208 -13 59 209 -8 minecraft:sandstone
execute if score #zs room matches 2 run fill 59 206 -11 59 208 -8 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 59 204 -14 59 207 -10 minecraft:terracotta
execute if score #zs room matches 2 run fill 59 210 -17 59 210 -13 minecraft:terracotta
execute if score #zs room matches 2 run fill 59 202 -16 59 203 -11 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 41 207 -20 45 210 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 40 207 -20 43 210 -20 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 53 209 -20 56 210 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 45 203 -20 45 204 -20 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 51 208 -20 55 208 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 53 203 -1 58 204 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 42 205 -1 42 208 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 46 208 -1 51 210 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 55 202 -1 58 202 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 44 209 -1 49 210 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 43 201 -15 43 201 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill 42 201 -14 42 201 -10 minecraft:red_sand
execute if score #zs room matches 2 run fill 44 201 -14 45 201 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill 45 201 -13 45 201 -9 minecraft:red_sand
execute if score #zs room matches 2 run fill 43 201 -11 44 201 -9 minecraft:red_sand
execute if score #zs room matches 2 run fill 43 201 -13 44 206 -13 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 43 207 -13 44 207 -13 minecraft:red_sand
execute if score #zs room matches 2 run fill 43 201 -12 44 206 -12 minecraft:terracotta
execute if score #zs room matches 2 run fill 43 207 -12 44 207 -12 minecraft:red_sand
execute if score #zs room matches 2 positioned 55 201 -13 run function rlk:room/prop/sd_palm
execute if score #zs room matches 2 positioned 58 201 -14 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 2 positioned 45 201 -19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 43 201 -5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 42 201 -18 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 55 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 45 201 -2 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 48 201 -9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 54 201 -3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock 43 208 -13 minecraft:dead_bush keep
return 3
