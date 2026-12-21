# 구역 건설 (normal7_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 10 200 12 13 200 15 minecraft:sand
execute if score #zs room matches 2 run fill 0 202 6 0 205 11 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 201 1 0 204 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 0 207 10 0 207 15 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 203 14 0 204 19 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 208 2 19 210 4 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 19 208 10 19 210 15 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 19 203 8 19 204 13 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 19 202 8 19 202 13 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 19 205 0 19 208 3 minecraft:sandstone
execute if score #zs room matches 2 run fill 2 209 0 2 210 0 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 12 204 0 12 204 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 17 201 0 19 201 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 10 210 0 15 210 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 5 205 0 9 206 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 16 207 0 19 207 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 5 210 19 6 210 19 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 7 208 19 12 210 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 17 202 19 17 204 19 minecraft:terracotta
execute if score #zs room matches 2 run fill 14 203 19 17 205 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 3 201 1 3 201 3 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 3 2 201 3 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 1 2 201 2 minecraft:sandstone
execute if score #zs room matches 2 run fill 2 202 1 2 202 2 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 2 1 201 2 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 202 2 1 202 2 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 1 1 202 1 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 203 1 1 203 1 minecraft:red_sand
execute if score #zs room matches 2 run fill 17 201 8 18 207 9 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 17 208 8 18 208 9 minecraft:red_sand
execute if score #zs room matches 2 run fill 17 201 10 17 207 11 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 17 208 10 17 208 11 minecraft:red_sand
execute if score #zs room matches 2 run fill 18 201 10 18 207 11 minecraft:terracotta
execute if score #zs room matches 2 run fill 18 208 10 18 208 11 minecraft:red_sand
execute if score #zs room matches 2 positioned 1 201 16 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned 4 201 3 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned 7 201 4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 7 201 6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 8 201 13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 2 201 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 17 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 8 201 6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 17 201 16 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 6 201 12 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 run setblock 17 209 8 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 17 209 10 minecraft:dead_bush keep
return 3
