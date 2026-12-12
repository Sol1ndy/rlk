# 구역 건설 (normal28_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 6 200 14 10 200 16 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 1 200 16 3 200 18 minecraft:sand
execute if score #zs room matches 2 run fill 0 208 10 0 209 13 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 202 16 0 203 16 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 210 7 0 210 11 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 209 8 19 209 9 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 19 210 13 19 210 14 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 19 202 8 19 203 12 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 19 201 8 19 202 10 minecraft:sandstone
execute if score #zs room matches 2 run fill 19 210 14 19 210 18 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 19 201 14 19 204 18 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 13 202 0 16 204 0 minecraft:sandstone
execute if score #zs room matches 2 run fill 3 208 0 5 209 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 6 208 0 8 208 0 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 210 0 3 210 0 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 207 19 6 207 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 0 202 19 0 203 19 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 8 207 19 12 209 19 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 2 207 19 5 209 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 3 210 19 4 210 19 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 2 201 1 3 201 1 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 2 3 201 5 minecraft:red_sand
execute if score #zs room matches 2 run fill 4 201 6 4 201 6 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 7 5 201 9 minecraft:red_sand
execute if score #zs room matches 2 run fill 16 201 7 18 201 7 minecraft:red_sand
execute if score #zs room matches 2 run fill 4 201 8 4 201 10 minecraft:red_sand
execute if score #zs room matches 2 run fill 15 201 8 16 201 8 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 9 3 201 10 minecraft:red_sand
execute if score #zs room matches 2 run fill 15 201 9 15 201 14 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 10 1 201 11 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 11 2 201 11 minecraft:red_sand
execute if score #zs room matches 2 run fill 12 201 15 14 201 15 minecraft:red_sand
execute if score #zs room matches 2 run fill 13 201 16 13 201 17 minecraft:red_sand
execute if score #zs room matches 2 run fill 14 201 17 14 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill 15 201 18 16 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 1 1 201 9 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 202 1 1 202 9 minecraft:red_sand
execute if score #zs room matches 2 run fill 2 201 2 2 201 8 minecraft:sandstone
execute if score #zs room matches 2 run fill 2 202 2 2 202 8 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 6 3 201 8 minecraft:sandstone
execute if score #zs room matches 2 run fill 3 202 6 3 202 8 minecraft:red_sand
execute if score #zs room matches 2 run fill 4 201 7 4 201 7 minecraft:sandstone
execute if score #zs room matches 2 run fill 4 202 7 4 202 7 minecraft:red_sand
execute if score #zs room matches 2 run fill 17 201 8 18 201 9 minecraft:sandstone
execute if score #zs room matches 2 run fill 17 202 8 18 202 9 minecraft:red_sand
execute if score #zs room matches 2 run fill 16 201 9 16 201 14 minecraft:sandstone
execute if score #zs room matches 2 run fill 16 202 9 16 202 14 minecraft:red_sand
execute if score #zs room matches 2 run fill 15 201 15 15 201 17 minecraft:sandstone
execute if score #zs room matches 2 run fill 15 202 15 15 202 17 minecraft:red_sand
execute if score #zs room matches 2 run fill 14 201 16 14 201 16 minecraft:sandstone
execute if score #zs room matches 2 run fill 14 202 16 14 202 16 minecraft:red_sand
execute if score #zs room matches 2 run fill 16 201 16 16 201 17 minecraft:sandstone
execute if score #zs room matches 2 run fill 16 202 16 16 202 17 minecraft:red_sand
execute if score #zs room matches 2 run fill 17 201 17 18 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill 17 202 17 18 202 18 minecraft:red_sand
execute if score #zs room matches 2 run fill 17 201 10 18 202 16 minecraft:sandstone
execute if score #zs room matches 2 run fill 17 203 10 18 203 16 minecraft:red_sand
execute if score #zs room matches 2 run fill 16 201 15 16 202 15 minecraft:sandstone
execute if score #zs room matches 2 run fill 16 203 15 16 203 15 minecraft:red_sand
execute if score #zs room matches 2 run fill 1 201 12 2 205 15 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 1 206 12 2 206 15 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 12 4 206 13 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 3 207 12 4 207 13 minecraft:red_sand
execute if score #zs room matches 2 positioned 16 203 14 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned 5 201 16 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned 12 201 8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 10 201 6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 11 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 12 201 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 10 201 5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 5 202 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 17 203 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 17 203 17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 run setblock 1 207 15 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 2 207 12 minecraft:dead_bush keep
return 3
