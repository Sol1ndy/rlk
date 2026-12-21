# 구역 건설 (normal28_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:red_sand
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 0 201 -20 18 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 0 201 -1 18 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -7 200 -17 -3 200 -15 minecraft:sand
execute if score #zs room matches 2 run fill -13 200 -6 -11 200 -3 minecraft:sand
execute if score #zs room matches 2 run fill 5 200 -17 9 200 -14 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -10 200 -8 -9 200 -5 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -4 200 -7 0 200 -6 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 6 200 -14 8 200 -13 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -20 205 -16 -20 206 -14 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 210 -16 -20 210 -16 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 208 -12 -20 209 -11 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 207 -10 -20 210 -6 minecraft:terracotta
execute if score #zs room matches 2 run fill -7 201 -20 -6 202 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -7 204 -20 -2 204 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill -13 201 -20 -12 201 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill -18 205 -20 -16 206 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -5 206 -20 -4 208 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -6 202 -1 -2 203 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -9 206 -1 -5 207 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -19 205 -1 -18 206 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -5 201 -1 -1 203 -1 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -7 204 -1 -6 205 -1 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 19 203 -20 19 206 -17 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 19 207 -6 19 208 -3 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 19 201 -12 19 203 -9 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 19 208 -13 19 210 -11 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 19 207 -15 19 210 -10 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 19 206 -19 19 207 -19 minecraft:sandstone
execute if score #zs room matches 2 run fill 4 202 -20 4 204 -20 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 6 201 -20 7 201 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 6 204 -20 11 207 -20 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 8 208 -20 12 209 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill 6 208 -20 10 208 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill 1 209 -1 1 209 -1 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 3 201 -1 7 202 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 14 209 -1 19 210 -1 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -17 201 -19 -17 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -16 201 -14 -15 201 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -13 -16 201 -13 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -8 -18 201 -7 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -7 -17 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 201 -7 5 201 -7 minecraft:red_sand
execute if score #zs room matches 2 run fill -1 201 -5 3 201 -5 minecraft:red_sand
execute if score #zs room matches 2 run fill -2 201 -4 -1 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 3 201 -4 3 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -19 -18 201 -14 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 -19 -18 202 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -14 -17 201 -14 minecraft:sandstone
execute if score #zs room matches 2 run fill -17 202 -14 -17 202 -14 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -6 -18 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 -6 -18 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill 0 201 -4 2 201 -2 minecraft:sandstone
execute if score #zs room matches 2 run fill 0 202 -4 2 202 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -10 201 -12 -9 205 -11 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -10 206 -12 -9 206 -11 minecraft:red_sand
execute if score #zs room matches 2 run fill -11 201 -11 -11 205 -10 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -11 206 -11 -11 206 -10 minecraft:red_sand
execute if score #zs room matches 2 run fill -10 201 -10 -10 205 -10 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -10 206 -10 -10 206 -10 minecraft:red_sand
execute if score #zs room matches 2 run fill -2 201 -19 1 206 -19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -2 207 -19 1 207 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -12 -16 207 -11 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -17 208 -12 -16 208 -11 minecraft:red_sand
execute if score #zs room matches 2 run fill 5 186 -20 10 199 -10 minecraft:sandstone
execute if score #zs room matches 2 run fill 6 186 -19 9 186 -11 minecraft:sandstone
execute if score #zs room matches 2 run fill 6 187 -19 9 188 -11 minecraft:sand
execute if score #zs room matches 3 run fill 6 189 -19 9 201 -11 minecraft:air
execute if score #zs room matches 4 positioned -7 201 -14 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned -14 201 -8 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 5 positioned -19 203 -3 run function rlk:room/prop/sd_rock
execute if score #zs room matches 5 positioned -17 202 -19 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 5 positioned 10 201 -11 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 5 positioned -10 201 -6 run function rlk:room/prop/sd_palm
execute if score #zs room matches 5 positioned 14 201 -15 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 5 positioned 14 201 -9 run function rlk:room/prop/sd_pots
execute if score #zs room matches 5 positioned -2 201 -6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -5 201 -17 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -18 203 -14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 5 201 -12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -1 201 -11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 9 201 -6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned -5 201 -5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 9 201 -12 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 7 201 -15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 5 positioned 3 201 -13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned 2 201 -14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 positioned -7 201 -10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 5 run setblock -17 209 -12 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -16 209 -12 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -11 207 -11 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -9 207 -12 minecraft:dead_bush keep
execute if score #zs room matches 5 run setblock -9 207 -11 minecraft:dead_bush keep
return 6
