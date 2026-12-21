# 구역 건설 (first0_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -12 200 7 -10 200 9 minecraft:sandstone
execute if score #zs room matches 2 run fill -10 200 8 -8 200 11 minecraft:sandstone
execute if score #zs room matches 2 run fill -12 200 10 -9 200 13 minecraft:sand
execute if score #zs room matches 2 run fill -20 208 5 -20 208 9 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 207 8 -20 209 12 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -20 205 14 -20 207 14 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -20 205 10 -20 205 10 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 201 18 -20 203 19 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -20 202 6 -20 203 11 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -1 210 3 -1 210 5 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 207 10 -1 208 10 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 208 10 -1 210 11 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -1 207 0 -1 209 2 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -17 205 0 -14 208 0 minecraft:sandstone
execute if score #zs room matches 2 run fill -5 210 0 -1 210 0 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -8 208 0 -3 208 0 minecraft:sandstone
execute if score #zs room matches 2 run fill -15 208 0 -10 208 0 minecraft:terracotta
execute if score #zs room matches 2 run fill -12 205 0 -8 205 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -11 203 0 -9 204 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -11 208 19 -10 209 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -15 210 19 -10 210 19 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -13 201 19 -8 201 19 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -10 206 19 -5 206 19 minecraft:sandstone
execute if score #zs room matches 2 run fill -16 203 19 -16 203 19 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -16 201 4 -14 201 5 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 5 -17 201 13 minecraft:red_sand
execute if score #zs room matches 2 run fill -13 201 5 -12 201 5 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 6 -19 201 14 minecraft:red_sand
execute if score #zs room matches 2 run fill -16 201 6 -15 201 13 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 14 -18 201 14 minecraft:red_sand
execute if score #zs room matches 2 run fill -15 201 14 -15 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -14 201 16 -14 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 15 -18 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 15 -18 202 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 16 -16 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill -17 202 16 -16 202 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 14 -16 207 15 minecraft:terracotta
execute if score #zs room matches 2 run fill -17 208 14 -16 208 15 minecraft:red_sand
execute if score #zs room matches 2 positioned -17 202 5 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned -10 201 3 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 2 positioned -7 201 5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -12 201 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -18 202 8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -3 201 18 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -17 202 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -6 201 7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 run setblock -16 209 15 minecraft:dead_bush keep
return 3
