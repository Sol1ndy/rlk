# 구역 건설 (normal20_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -29 200 -10 -27 200 -7 minecraft:sand
execute if score #zs room matches 2 run fill -30 200 -9 -28 200 -6 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -35 200 -8 -33 200 -6 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -40 201 -12 -40 203 -10 minecraft:terracotta
execute if score #zs room matches 2 run fill -40 207 -16 -40 209 -16 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -40 206 -20 -40 206 -19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -40 209 -10 -40 210 -5 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -40 206 -20 -40 207 -15 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -21 205 -11 -21 206 -11 minecraft:terracotta
execute if score #zs room matches 2 run fill -21 201 -20 -21 201 -16 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -21 202 -19 -21 202 -18 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -21 202 -19 -21 202 -18 minecraft:sandstone
execute if score #zs room matches 2 run fill -32 205 -20 -28 208 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill -37 206 -20 -35 209 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill -40 204 -1 -35 206 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -29 209 -1 -25 210 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -31 201 -1 -29 201 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -28 209 -1 -28 210 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -38 206 -1 -33 207 -1 minecraft:terracotta
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -31 201 -19 -30 201 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill -22 201 -19 -22 201 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill -31 201 -18 -31 201 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill -30 201 -17 -30 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -26 201 -17 -22 201 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill -27 201 -16 -27 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -29 201 -15 -28 201 -15 minecraft:red_sand
execute if score #zs room matches 2 run fill -29 201 -19 -29 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill -29 202 -19 -29 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill -23 201 -19 -23 201 -18 minecraft:sandstone
execute if score #zs room matches 2 run fill -23 202 -19 -23 202 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill -30 201 -18 -30 201 -18 minecraft:sandstone
execute if score #zs room matches 2 run fill -30 202 -18 -30 202 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill -26 201 -18 -24 201 -18 minecraft:sandstone
execute if score #zs room matches 2 run fill -26 202 -18 -24 202 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill -22 201 -18 -22 201 -18 minecraft:sandstone
execute if score #zs room matches 2 run fill -22 202 -18 -22 202 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill -27 201 -17 -27 201 -17 minecraft:sandstone
execute if score #zs room matches 2 run fill -27 202 -17 -27 202 -17 minecraft:red_sand
execute if score #zs room matches 2 run fill -28 201 -16 -28 201 -16 minecraft:sandstone
execute if score #zs room matches 2 run fill -28 202 -16 -28 202 -16 minecraft:red_sand
execute if score #zs room matches 2 run fill -28 201 -19 -24 202 -19 minecraft:sandstone
execute if score #zs room matches 2 run fill -28 203 -19 -24 203 -19 minecraft:red_sand
execute if score #zs room matches 2 run fill -28 201 -18 -27 202 -18 minecraft:sandstone
execute if score #zs room matches 2 run fill -28 203 -18 -27 203 -18 minecraft:red_sand
execute if score #zs room matches 2 run fill -28 201 -17 -28 202 -17 minecraft:sandstone
execute if score #zs room matches 2 run fill -28 203 -17 -28 203 -17 minecraft:red_sand
execute if score #zs room matches 2 positioned -36 201 -13 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned -36 201 -19 run function rlk:room/prop/sd_pots
execute if score #zs room matches 2 positioned -39 201 -11 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 2 positioned -37 201 -5 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -39 201 -15 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -37 201 -19 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -22 201 -6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -31 201 -3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -31 201 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -38 201 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -37 201 -14 run function rlk:room/prop/sd_dry
return 3
