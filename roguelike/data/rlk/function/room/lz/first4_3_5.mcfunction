# 구역 건설 (first4_3, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 13 200 12 15 200 13 minecraft:sandstone
execute if score #zs room matches 1 run fill 2 200 8 4 200 11 minecraft:sand
execute if score #zs room matches 1 run fill 0 204 5 0 204 6 minecraft:terracotta
execute if score #zs room matches 1 run fill 0 204 11 0 206 15 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 206 6 0 206 10 minecraft:sandstone
execute if score #zs room matches 1 run fill 0 204 5 0 207 5 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 19 203 3 19 206 5 minecraft:sandstone
execute if score #zs room matches 1 run fill 19 210 0 19 210 5 minecraft:terracotta
execute if score #zs room matches 1 run fill 19 207 14 19 209 17 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 3 201 0 8 201 0 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill 9 208 0 11 208 0 minecraft:sandstone
execute if score #zs room matches 1 run fill 5 206 0 6 209 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 6 206 19 8 206 19 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 13 201 19 14 202 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 14 208 19 14 210 19 minecraft:sandstone
execute if score #zs room matches 1 run fill 13 201 19 17 202 19 minecraft:red_sandstone
execute if score #zs room matches 1 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 1 run fill 1 201 1 2 201 3 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 1 13 201 2 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 3 5 201 3 minecraft:red_sand
execute if score #zs room matches 1 run fill 13 201 3 13 201 4 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 4 6 201 5 minecraft:red_sand
execute if score #zs room matches 1 run fill 7 201 5 12 201 5 minecraft:red_sand
execute if score #zs room matches 1 run fill 3 201 1 11 201 2 minecraft:sandstone
execute if score #zs room matches 1 run fill 3 202 1 11 202 2 minecraft:red_sand
execute if score #zs room matches 1 run fill 6 201 3 10 201 3 minecraft:sandstone
execute if score #zs room matches 1 run fill 6 202 3 10 202 3 minecraft:red_sand
execute if score #zs room matches 1 run fill 7 201 4 10 201 4 minecraft:sandstone
execute if score #zs room matches 1 run fill 7 202 4 10 202 4 minecraft:red_sand
execute if score #zs room matches 1 run fill 11 201 3 11 207 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 11 208 3 11 208 4 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 4 12 207 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill 12 208 4 12 208 4 minecraft:red_sand
execute if score #zs room matches 1 run fill 12 201 3 12 207 3 minecraft:terracotta
execute if score #zs room matches 1 run fill 12 208 3 12 208 3 minecraft:red_sand
execute if score #zs room matches 1 run fill 15 186 0 19 199 12 minecraft:sandstone
execute if score #zs room matches 1 run fill 16 186 1 18 186 11 minecraft:sandstone
execute if score #zs room matches 1 run fill 16 187 1 18 188 11 minecraft:sand
execute if score #zs room matches 2 run fill 16 189 1 18 201 11 minecraft:air
execute if score #zs room matches 3 positioned 10 201 15 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 3 positioned 3 203 1 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 3 positioned 8 201 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned 12 201 9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned 18 201 11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned 17 201 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned 4 203 2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned 6 203 1 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned 7 201 13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 run setblock 12 209 4 minecraft:dead_bush keep
return 4
