# 구역 건설 (normal19_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -39 200 -12 -35 200 -10 minecraft:sand
execute if score #zs room matches 1 run fill -39 200 -9 -36 200 -8 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -40 201 -4 -40 201 -4 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -40 205 -11 -40 206 -7 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -40 202 -20 -40 203 -15 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -40 205 -17 -40 205 -17 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -40 202 -8 -40 204 -7 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -40 207 -17 -40 208 -15 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -21 202 -13 -21 202 -8 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 201 -9 -21 204 -6 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -21 202 -16 -21 205 -11 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 202 -6 -21 205 -1 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -21 202 -4 -21 202 -2 minecraft:terracotta
execute if score #zs room matches 1 run fill -21 210 -5 -21 210 -3 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -33 201 -20 -30 202 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -40 205 -20 -35 207 -20 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -35 201 -20 -30 204 -20 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -27 202 -20 -24 204 -20 minecraft:terracotta
execute if score #zs room matches 1 run fill -25 204 -1 -21 207 -1 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -27 208 -1 -25 210 -1 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -36 208 -1 -32 210 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill -28 207 -1 -25 207 -1 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -24 204 -1 -22 204 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill -39 206 -1 -35 206 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 1 run fill -32 201 -5 -27 201 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 -4 -31 201 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill -26 201 -4 -22 201 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill -31 201 -3 -31 201 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill -25 201 -3 -22 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -28 201 -2 -26 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 -4 -27 201 -3 minecraft:sandstone
execute if score #zs room matches 1 run fill -30 202 -4 -27 202 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill -26 201 -3 -26 201 -3 minecraft:sandstone
execute if score #zs room matches 1 run fill -26 202 -3 -26 202 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill -31 201 -2 -31 207 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -31 208 -2 -31 208 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 -2 -29 207 -2 minecraft:terracotta
execute if score #zs room matches 1 run fill -30 208 -2 -29 208 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 186 -11 -35 199 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill -39 186 -10 -36 186 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill -39 187 -10 -36 188 -2 minecraft:sand
execute if score #zs room matches 2 run fill -39 189 -10 -36 201 -2 minecraft:air
execute if score #zs room matches 3 positioned -26 202 -4 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 3 positioned -25 202 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -35 201 -12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -22 201 -5 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned -35 201 -6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -38 201 -16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -32 201 -3 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned -25 201 -12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -32 201 -7 run function rlk:room/prop/sd_bush
return 4
