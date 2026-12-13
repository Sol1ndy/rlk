# 구역 건설 (levelup2_3, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -8 200 -28 -4 200 -26 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -12 200 -27 -10 200 -26 minecraft:sandstone
execute if score #zs room matches 2 run fill -10 200 -34 -7 200 -33 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -20 209 -29 -20 210 -25 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 208 -34 -20 210 -32 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 201 -35 -20 204 -30 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 201 -38 -20 203 -36 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 208 -38 -20 208 -33 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 202 -32 -1 202 -28 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 210 -37 -1 210 -32 minecraft:terracotta
execute if score #zs room matches 2 run fill -1 208 -29 -1 208 -26 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -10 209 -40 -5 209 -40 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -12 207 -40 -10 210 -40 minecraft:terracotta
execute if score #zs room matches 2 run fill -13 203 -40 -8 203 -40 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 -21 -18 202 -21 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -8 210 -21 -6 210 -21 minecraft:terracotta
execute if score #zs room matches 2 run fill -15 210 -21 -13 210 -21 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -5 205 -21 -3 207 -21 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 210 -21 -17 210 -21 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -8 203 -21 -4 206 -21 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -11 201 -25 -7 201 -25 minecraft:red_sand
execute if score #zs room matches 2 run fill -11 201 -24 -10 201 -22 minecraft:red_sand
execute if score #zs room matches 2 run fill -6 201 -24 -2 201 -24 minecraft:red_sand
execute if score #zs room matches 2 run fill -9 201 -22 -9 201 -22 minecraft:red_sand
execute if score #zs room matches 2 run fill -9 201 -24 -7 201 -23 minecraft:sandstone
execute if score #zs room matches 2 run fill -9 202 -24 -7 202 -23 minecraft:red_sand
execute if score #zs room matches 2 run fill -6 201 -23 -2 201 -22 minecraft:sandstone
execute if score #zs room matches 2 run fill -6 202 -23 -2 202 -22 minecraft:red_sand
execute if score #zs room matches 2 run fill -8 201 -22 -7 201 -22 minecraft:sandstone
execute if score #zs room matches 2 run fill -8 202 -22 -7 202 -22 minecraft:red_sand
execute if score #zs room matches 2 run fill -4 201 -39 -2 205 -39 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -4 206 -39 -2 206 -39 minecraft:red_sand
execute if score #zs room matches 2 positioned -15 201 -37 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 2 positioned -9 201 -39 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned -14 201 -25 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -8 201 -36 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned -10 202 -25 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 2 positioned -13 201 -30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -9 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -4 201 -25 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -11 201 -26 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -2 201 -33 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -6 201 -27 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -7 201 -34 run function rlk:room/prop/sd_bush
return 3
