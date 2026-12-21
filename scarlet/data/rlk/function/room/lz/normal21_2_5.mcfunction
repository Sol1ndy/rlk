# 구역 건설 (normal21_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -34 200 -11 -33 200 -10 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -32 200 -12 -28 200 -11 minecraft:sand
execute if score #zs room matches 1 run fill -33 200 -13 -31 200 -10 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 208 -14 -40 210 -12 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -40 201 -14 -40 202 -11 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -40 201 -1 -40 202 -1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -40 208 -16 -40 210 -11 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 207 -6 -21 209 -6 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -21 210 -12 -21 210 -8 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -21 201 -11 -21 203 -7 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -28 206 -20 -23 209 -20 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -37 201 -20 -35 201 -20 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -40 203 -20 -37 204 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill -30 205 -20 -29 206 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 201 -20 -35 202 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill -28 208 -1 -23 208 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill -25 204 -1 -23 207 -1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -29 201 -1 -25 203 -1 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -34 208 -1 -34 210 -1 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 1 run fill -39 201 -10 -37 201 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 -9 -36 201 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill -38 201 -6 -37 201 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 -4 -39 207 -4 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -39 208 -4 -39 208 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 -6 -39 207 -5 minecraft:terracotta
execute if score #zs room matches 1 run fill -39 208 -6 -39 208 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 186 -20 -31 199 -16 minecraft:sandstone
execute if score #zs room matches 1 run fill -39 186 -19 -32 186 -17 minecraft:sandstone
execute if score #zs room matches 1 run fill -39 187 -19 -32 188 -17 minecraft:sand
execute if score #zs room matches 2 run fill -39 189 -19 -32 201 -17 minecraft:air
execute if score #zs room matches 3 positioned -35 201 -4 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 3 positioned -36 201 -16 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 3 positioned -31 201 -17 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 3 positioned -37 202 -9 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 3 positioned -39 201 -16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -35 201 -10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned -39 201 -14 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned -38 202 -8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -38 202 -6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned -22 201 -10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned -24 201 -12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -26 201 -3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 run setblock -39 209 -5 minecraft:dead_bush keep
return 4
