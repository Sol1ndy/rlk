# 구역 건설 (boss1_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 4 -11 200 6 minecraft:sandstone
execute if score #zs room matches 2 run fill -4 200 12 -3 200 15 minecraft:sand
execute if score #zs room matches 2 run fill -20 203 18 -20 203 18 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 207 11 -20 208 12 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 201 17 -20 203 18 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 204 0 -20 206 3 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 203 11 -20 206 16 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 204 12 -20 204 16 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -1 210 7 -1 210 11 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -1 204 5 -1 207 7 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -1 204 11 -1 206 12 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 208 11 -1 210 15 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 203 14 -1 203 15 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 210 4 -1 210 4 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -18 203 0 -14 204 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -17 201 0 -12 202 0 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -15 208 0 -14 210 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -17 204 19 -12 205 19 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -4 208 19 -3 210 19 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -20 210 19 -15 210 19 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -5 203 19 -3 205 19 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 204 19 -16 205 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -4 201 1 -2 201 4 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 6 -18 201 14 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 7 -16 201 12 minecraft:red_sand
execute if score #zs room matches 2 run fill -15 201 9 -15 201 11 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 13 -16 207 13 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -17 208 13 -16 208 13 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 14 -16 207 14 minecraft:terracotta
execute if score #zs room matches 2 run fill -17 208 14 -16 208 14 minecraft:red_sand
execute if score #zs room matches 2 positioned -14 201 16 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 2 positioned -17 202 8 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned -13 201 17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -19 201 16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -11 201 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -3 201 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -10 201 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -10 201 16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock -17 209 13 minecraft:dead_bush keep
return 3
