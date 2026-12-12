# 구역 건설 (root2_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:red_sand
execute if score #zs room matches 2 run fill -20 201 0 -20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -19 201 19 -2 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -11 200 -18 -10 200 -16 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -11 200 -8 -9 200 -5 minecraft:sandstone
execute if score #zs room matches 3 run fill -6 200 -9 -2 200 -7 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -17 200 -1 -13 200 2 minecraft:sand
execute if score #zs room matches 3 run fill -11 200 -4 -7 200 -3 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -20 201 -3 -20 203 -3 minecraft:sandstone
execute if score #zs room matches 3 run fill -20 201 -8 -20 201 -7 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -20 202 -14 -20 203 -12 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill -20 202 -4 -20 202 -2 minecraft:sandstone
execute if score #zs room matches 3 run fill -20 205 -17 -20 205 -16 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill -1 209 -1 -1 210 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -1 209 -19 -1 210 -14 minecraft:sandstone
execute if score #zs room matches 3 run fill -1 203 -3 -1 205 -2 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill -1 204 -19 -1 205 -19 minecraft:sandstone
execute if score #zs room matches 3 run fill -1 204 -6 -1 204 -4 minecraft:terracotta
execute if score #zs room matches 3 run fill -1 203 -15 -1 205 -13 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -13 207 -20 -10 208 -20 minecraft:sandstone
execute if score #zs room matches 4 run fill -9 205 -20 -9 205 -20 minecraft:terracotta
execute if score #zs room matches 4 run fill -19 209 -20 -15 210 -20 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -20 205 4 -20 206 7 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -20 206 12 -20 209 15 minecraft:terracotta
execute if score #zs room matches 4 run fill -20 209 15 -20 210 19 minecraft:sandstone
execute if score #zs room matches 4 run fill -20 205 14 -20 208 19 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -20 208 5 -20 208 6 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -1 209 9 -1 210 14 minecraft:sandstone
execute if score #zs room matches 4 run fill -1 208 5 -1 208 8 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -1 207 2 -1 209 4 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -1 210 14 -1 210 16 minecraft:orange_terracotta
execute if score #zs room matches 4 run fill -1 205 15 -1 205 18 minecraft:sandstone
execute if score #zs room matches 4 run fill -1 208 0 -1 210 4 minecraft:terracotta
execute if score #zs room matches 4 run fill -17 203 19 -12 205 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -15 209 19 -15 210 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 4 run fill -19 202 19 -17 203 19 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -1 204 19 -1 205 19 minecraft:cut_sandstone
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -17 201 -19 -17 201 -15 minecraft:red_sand
execute if score #zs room matches 4 run fill -16 201 -14 -15 201 -14 minecraft:red_sand
execute if score #zs room matches 4 run fill -15 201 -13 -15 201 -7 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 -11 -16 201 -11 minecraft:red_sand
execute if score #zs room matches 4 run fill -16 201 -10 -16 201 -10 minecraft:red_sand
execute if score #zs room matches 4 run fill -14 201 -6 -13 201 -6 minecraft:red_sand
execute if score #zs room matches 4 run fill -15 201 -5 -14 201 -5 minecraft:red_sand
execute if score #zs room matches 4 run fill -16 201 -4 -15 201 -3 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 -3 -17 201 -2 minecraft:red_sand
execute if score #zs room matches 4 run fill -5 201 5 -2 201 5 minecraft:red_sand
execute if score #zs room matches 4 run fill -6 201 6 -4 201 6 minecraft:red_sand
execute if score #zs room matches 4 run fill -2 201 6 -2 201 6 minecraft:red_sand
execute if score #zs room matches 4 run fill -6 201 7 -6 201 13 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 12 -17 201 12 minecraft:red_sand
execute if score #zs room matches 4 run fill -17 201 13 -16 201 13 minecraft:red_sand
execute if score #zs room matches 4 run fill -16 201 14 -15 201 14 minecraft:red_sand
execute if score #zs room matches 4 run fill -8 201 14 -7 201 14 minecraft:red_sand
execute if score #zs room matches 4 run fill -15 201 15 -15 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -7 201 15 -7 201 15 minecraft:red_sand
execute if score #zs room matches 4 run fill -6 201 16 -4 201 16 minecraft:red_sand
execute if score #zs room matches 4 run fill -2 201 16 -2 201 17 minecraft:red_sand
execute if score #zs room matches 4 run fill -5 201 17 -3 201 17 minecraft:red_sand
execute if score #zs room matches 4 run fill -16 201 18 -16 201 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 -19 -18 201 -19 minecraft:sandstone
execute if score #zs room matches 4 run fill -19 202 -19 -18 202 -19 minecraft:red_sand
execute if score #zs room matches 4 run fill -18 201 -18 -18 201 -15 minecraft:sandstone
execute if score #zs room matches 4 run fill -18 202 -18 -18 202 -15 minecraft:red_sand
execute if score #zs room matches 4 run fill -17 201 -14 -17 201 -12 minecraft:sandstone
execute if score #zs room matches 4 run fill -17 202 -14 -17 202 -12 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 -13 -19 201 -12 minecraft:sandstone
execute if score #zs room matches 4 run fill -19 202 -13 -19 202 -12 minecraft:red_sand
execute if score #zs room matches 4 run fill -16 201 -13 -16 201 -12 minecraft:sandstone
execute if score #zs room matches 4 run fill -16 202 -13 -16 202 -12 minecraft:red_sand
execute if score #zs room matches 4 run fill -18 201 -12 -18 201 -12 minecraft:sandstone
execute if score #zs room matches 4 run fill -18 202 -12 -18 202 -12 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 -10 -17 201 -4 minecraft:sandstone
execute if score #zs room matches 4 run fill -19 202 -10 -17 202 -4 minecraft:red_sand
execute if score #zs room matches 4 run fill -16 201 -9 -16 201 -5 minecraft:sandstone
execute if score #zs room matches 4 run fill -16 202 -9 -16 202 -5 minecraft:red_sand
execute if score #zs room matches 4 run fill -15 201 -6 -15 201 -6 minecraft:sandstone
execute if score #zs room matches 4 run fill -15 202 -6 -15 202 -6 minecraft:red_sand
execute if score #zs room matches 4 run fill -3 201 6 -3 201 7 minecraft:sandstone
execute if score #zs room matches 4 run fill -3 202 6 -3 202 7 minecraft:red_sand
execute if score #zs room matches 4 run fill -5 201 7 -4 201 7 minecraft:sandstone
execute if score #zs room matches 4 run fill -5 202 7 -4 202 7 minecraft:red_sand
execute if score #zs room matches 4 run fill -2 201 7 -2 201 7 minecraft:sandstone
execute if score #zs room matches 4 run fill -2 202 7 -2 202 7 minecraft:red_sand
execute if score #zs room matches 4 run fill -5 201 8 -5 201 15 minecraft:sandstone
execute if score #zs room matches 4 run fill -5 202 8 -5 202 15 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 13 -18 201 18 minecraft:sandstone
execute if score #zs room matches 4 run fill -19 202 13 -18 202 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -17 201 14 -17 201 18 minecraft:sandstone
execute if score #zs room matches 4 run fill -17 202 14 -17 202 18 minecraft:red_sand
execute if score #zs room matches 4 run fill -6 201 14 -6 201 15 minecraft:sandstone
execute if score #zs room matches 4 run fill -6 202 14 -6 202 15 minecraft:red_sand
execute if score #zs room matches 4 run fill -16 201 15 -16 201 17 minecraft:sandstone
execute if score #zs room matches 4 run fill -16 202 15 -16 202 17 minecraft:red_sand
execute if score #zs room matches 4 run fill -4 201 15 -2 201 15 minecraft:sandstone
execute if score #zs room matches 4 run fill -4 202 15 -2 202 15 minecraft:red_sand
execute if score #zs room matches 4 run fill -3 201 16 -3 201 16 minecraft:sandstone
execute if score #zs room matches 4 run fill -3 202 16 -3 202 16 minecraft:red_sand
execute if score #zs room matches 4 run fill -19 201 -18 -19 202 -14 minecraft:sandstone
execute if score #zs room matches 4 run fill -19 203 -18 -19 203 -14 minecraft:red_sand
execute if score #zs room matches 4 run fill -18 201 -14 -18 202 -13 minecraft:sandstone
execute if score #zs room matches 4 run fill -18 203 -14 -18 203 -13 minecraft:red_sand
execute if score #zs room matches 4 run fill -4 201 8 -2 202 14 minecraft:sandstone
execute if score #zs room matches 4 run fill -4 203 8 -2 203 14 minecraft:red_sand
execute if score #zs room matches 4 positioned -6 201 -11 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 4 positioned -13 201 16 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 4 positioned -15 201 3 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 4 positioned -5 201 -2 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 4 positioned -3 201 1 run function rlk:room/prop/sd_rock
execute if score #zs room matches 4 positioned -15 201 9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -17 201 -1 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -15 201 4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -13 201 -15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -19 201 6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -11 201 -2 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -6 202 11 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -14 201 -16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -8 201 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -11 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 4 positioned -18 202 -3 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -12 201 14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 4 positioned -18 202 -2 run function rlk:room/prop/sd_bush
return 5
