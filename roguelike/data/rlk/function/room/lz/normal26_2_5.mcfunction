# 구역 건설 (normal26_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -20 -21 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -1 -21 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -19 -21 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -19 -21 209 -2 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 201 -20 -2 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -20 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -20 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 1 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -32 200 -19 -29 200 -18 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -5 200 14 -4 200 15 minecraft:sand
execute if score #zs room matches 1 run fill -13 200 -13 -10 200 -11 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -32 200 -18 -29 200 -17 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -36 200 -8 -33 200 -6 minecraft:sand
execute if score #zs room matches 1 run fill -15 200 -11 -14 200 -10 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 203 -18 -40 205 -13 minecraft:terracotta
execute if score #zs room matches 1 run fill -40 208 -1 -40 210 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -40 209 -15 -40 209 -12 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 203 -14 -40 204 -9 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -36 203 -20 -31 203 -20 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -22 207 -20 -22 207 -20 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -35 207 -20 -31 208 -20 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -34 201 -20 -33 203 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill -31 201 -20 -27 202 -20 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -35 205 -20 -33 207 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -38 206 -1 -37 206 -1 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -30 202 -1 -25 203 -1 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -35 208 -1 -35 209 -1 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -26 206 -1 -25 207 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill -34 203 -1 -31 205 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -38 209 -1 -37 210 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill -1 207 -3 -1 207 -3 minecraft:sandstone
execute if score #zs room matches 1 run fill -1 206 -18 -1 206 -14 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -1 207 -7 -1 209 -7 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -1 201 -16 -1 204 -12 minecraft:terracotta
execute if score #zs room matches 1 run fill -1 204 -4 -1 207 -4 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -9 209 -20 -9 210 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -8 208 -20 -3 209 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill -19 204 -20 -18 207 -20 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -17 207 -20 -15 210 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -18 208 -20 -15 210 -20 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -18 208 -20 -14 209 -20 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -20 210 12 -20 210 13 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -20 207 0 -20 210 3 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 201 11 -20 202 15 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -20 207 5 -20 209 9 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -1 201 4 -1 201 7 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -1 209 5 -1 210 9 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -1 205 4 -1 207 8 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -1 205 10 -1 208 14 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -7 210 19 -3 210 19 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -4 202 19 -3 205 19 minecraft:terracotta
execute if score #zs room matches 1 run fill -14 205 19 -10 206 19 minecraft:sandstone
execute if score #zs room matches 1 run fill -16 203 19 -11 206 19 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -11 205 19 -9 206 19 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -12 201 19 -12 202 19 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -20 -21 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -1 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -19 -21 210 -2 minecraft:air
execute if score #zs room matches 1 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -20 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -20 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 1 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 1 run fill -28 201 -14 -24 201 -14 minecraft:red_sand
execute if score #zs room matches 1 run fill -29 201 -13 -28 201 -13 minecraft:red_sand
execute if score #zs room matches 1 run fill -24 201 -13 -23 201 -13 minecraft:red_sand
execute if score #zs room matches 1 run fill -29 201 -12 -29 201 -9 minecraft:red_sand
execute if score #zs room matches 1 run fill -23 201 -12 -23 201 -9 minecraft:red_sand
execute if score #zs room matches 1 run fill -28 201 -9 -24 201 -9 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 -5 -7 201 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 -4 -13 201 3 minecraft:red_sand
execute if score #zs room matches 1 run fill -6 201 -4 -4 201 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 -3 -7 201 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 -2 -10 201 3 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 1 -12 201 4 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 2 -14 201 3 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 2 -11 201 12 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 3 -18 201 4 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 4 -19 201 8 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 5 -10 201 9 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 12 -10 201 16 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 13 -17 201 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 15 -14 201 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 16 -15 201 16 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 16 -11 201 17 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 17 -12 201 17 minecraft:red_sand
execute if score #zs room matches 1 run fill -14 201 18 -12 201 18 minecraft:red_sand
execute if score #zs room matches 1 run fill -27 201 -13 -25 201 -10 minecraft:sandstone
execute if score #zs room matches 1 run fill -27 202 -13 -25 202 -10 minecraft:red_sand
execute if score #zs room matches 1 run fill -28 201 -12 -28 201 -10 minecraft:sandstone
execute if score #zs room matches 1 run fill -28 202 -12 -28 202 -10 minecraft:red_sand
execute if score #zs room matches 1 run fill -24 201 -12 -24 201 -10 minecraft:sandstone
execute if score #zs room matches 1 run fill -24 202 -12 -24 202 -10 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 -4 -7 201 -4 minecraft:sandstone
execute if score #zs room matches 1 run fill -12 202 -4 -7 202 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 -3 -10 201 -3 minecraft:sandstone
execute if score #zs room matches 1 run fill -12 202 -3 -10 202 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 -2 -11 201 0 minecraft:sandstone
execute if score #zs room matches 1 run fill -12 202 -2 -11 202 0 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 1 -11 201 1 minecraft:sandstone
execute if score #zs room matches 1 run fill -11 202 1 -11 202 1 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 4 -13 201 8 minecraft:sandstone
execute if score #zs room matches 1 run fill -17 202 4 -13 202 8 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 5 -18 201 8 minecraft:sandstone
execute if score #zs room matches 1 run fill -18 202 5 -18 202 8 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 5 -12 201 8 minecraft:sandstone
execute if score #zs room matches 1 run fill -12 202 5 -12 202 8 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 13 -11 201 15 minecraft:sandstone
execute if score #zs room matches 1 run fill -13 202 13 -11 202 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 14 -14 201 14 minecraft:sandstone
execute if score #zs room matches 1 run fill -16 202 14 -14 202 14 minecraft:red_sand
execute if score #zs room matches 1 run fill -14 201 16 -12 201 16 minecraft:sandstone
execute if score #zs room matches 1 run fill -14 202 16 -12 202 16 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 13 -14 202 13 minecraft:sandstone
execute if score #zs room matches 1 run fill -15 203 13 -14 203 13 minecraft:red_sand
execute if score #zs room matches 1 run fill -16 201 13 -16 202 13 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -16 203 13 -16 203 13 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 201 9 -19 203 12 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -19 204 9 -19 204 12 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 9 -13 203 9 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -15 204 9 -13 204 9 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 10 -16 203 12 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -18 204 10 -16 204 12 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 12 -12 203 12 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -15 204 12 -12 204 12 minecraft:red_sand
execute if score #zs room matches 1 run fill -18 201 9 -16 203 9 minecraft:terracotta
execute if score #zs room matches 1 run fill -18 204 9 -16 204 9 minecraft:red_sand
execute if score #zs room matches 1 run fill -12 201 9 -12 203 11 minecraft:terracotta
execute if score #zs room matches 1 run fill -12 204 9 -12 204 11 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 10 -13 203 11 minecraft:terracotta
execute if score #zs room matches 1 run fill -15 204 10 -13 204 11 minecraft:red_sand
execute if score #zs room matches 1 run fill -19 186 -20 -15 199 -14 minecraft:sandstone
execute if score #zs room matches 1 run fill -19 186 -12 -15 199 -7 minecraft:sandstone
execute if score #zs room matches 1 run fill -28 186 -7 -20 199 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill -19 186 -5 -15 199 0 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 186 -1 -4 199 5 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 186 7 -4 199 13 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 186 15 -4 199 19 minecraft:sandstone
execute if score #zs room matches 1 run fill -18 186 -19 -16 186 -15 minecraft:sandstone
execute if score #zs room matches 1 run fill -18 187 -19 -16 188 -15 minecraft:sand
execute if score #zs room matches 1 run fill -18 189 -19 -16 201 -15 minecraft:air
execute if score #zs room matches 1 run fill -18 186 -11 -16 186 -8 minecraft:sandstone
execute if score #zs room matches 1 run fill -18 187 -11 -16 188 -8 minecraft:sand
execute if score #zs room matches 1 run fill -18 189 -11 -16 201 -8 minecraft:air
execute if score #zs room matches 1 run fill -27 186 -6 -21 186 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill -27 187 -6 -21 188 -2 minecraft:sand
execute if score #zs room matches 1 run fill -27 189 -6 -21 201 -2 minecraft:air
execute if score #zs room matches 1 run fill -18 186 -4 -16 186 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill -18 187 -4 -16 188 -1 minecraft:sand
execute if score #zs room matches 1 run fill -18 189 -4 -16 201 -1 minecraft:air
execute if score #zs room matches 1 run fill -7 186 0 -5 186 4 minecraft:sandstone
execute if score #zs room matches 1 run fill -7 187 0 -5 188 4 minecraft:sand
execute if score #zs room matches 1 run fill -7 189 0 -5 201 4 minecraft:air
execute if score #zs room matches 1 run fill -7 186 8 -5 186 12 minecraft:sandstone
execute if score #zs room matches 1 run fill -7 187 8 -5 188 12 minecraft:sand
execute if score #zs room matches 1 run fill -7 189 8 -5 201 12 minecraft:air
execute if score #zs room matches 1 run fill -7 186 16 -5 186 18 minecraft:sandstone
execute if score #zs room matches 1 run fill -7 187 16 -5 188 18 minecraft:sand
execute if score #zs room matches 2 run fill -7 189 16 -5 201 18 minecraft:air
execute if score #zs room matches 3 positioned -31 201 -12 run function rlk:room/prop/sd_pots
execute if score #zs room matches 4 positioned -11 202 4 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 5 positioned -25 203 -11 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned -16 202 15 run function rlk:room/prop/sd_rock
execute if score #zs room matches 7 positioned -28 202 -14 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 8 positioned -17 202 2 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 9 positioned -9 203 -4 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned -36 201 -8 run function rlk:room/prop/sd_palm
execute if score #zs room matches 9 positioned -12 201 -15 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 9 positioned -3 201 5 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 9 positioned -9 201 0 run function rlk:room/prop/sd_rock
execute if score #zs room matches 9 positioned -15 201 -6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -22 201 -19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -29 201 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -38 201 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -25 201 -8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -19 201 -6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -18 203 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -31 201 -2 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -21 201 -3 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -25 202 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -17 203 6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -7 201 -16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -7 201 -13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -9 201 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -14 203 5 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -2 201 4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -6 201 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -15 205 11 run function rlk:room/prop/sd_bush
execute if score #zs room matches 9 positioned -26 203 -11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -27 201 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 9 positioned -9 201 -2 run function rlk:room/prop/sd_dry
return 10
