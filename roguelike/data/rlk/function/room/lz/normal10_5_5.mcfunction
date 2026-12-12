# 구역 건설 (normal10_5, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 -29 -9 200 -28 minecraft:sandstone
execute if score #zs room matches 2 run fill -14 200 -30 -13 200 -27 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -12 200 -29 -10 200 -27 minecraft:sandstone
execute if score #zs room matches 2 run fill -16 200 -30 -13 200 -27 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 207 -40 -20 207 -36 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 206 -32 -20 206 -27 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -20 203 -40 -20 204 -40 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 202 -35 -20 205 -35 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 201 -40 -1 202 -36 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -1 206 -36 -1 207 -32 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 206 -22 -1 207 -22 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 208 -40 -15 210 -40 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -16 202 -40 -15 203 -40 minecraft:terracotta
execute if score #zs room matches 2 run fill -12 206 -40 -8 208 -40 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -17 203 -40 -12 205 -40 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 204 -40 -15 207 -40 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -19 206 -21 -14 209 -21 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -12 204 -21 -9 207 -21 minecraft:sandstone
execute if score #zs room matches 2 run fill -13 205 -21 -9 205 -21 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -14 201 -25 -12 201 -25 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -24 -15 201 -24 minecraft:red_sand
execute if score #zs room matches 2 run fill -12 201 -24 -12 201 -22 minecraft:red_sand
execute if score #zs room matches 2 run fill -14 201 -24 -13 201 -22 minecraft:sandstone
execute if score #zs room matches 2 run fill -14 202 -24 -13 202 -22 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -23 -15 201 -23 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 -23 -15 202 -23 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -22 -15 202 -22 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 203 -22 -15 203 -22 minecraft:red_sand
execute if score #zs room matches 2 positioned -9 201 -23 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned -17 201 -30 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -8 201 -33 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -16 201 -39 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -11 201 -27 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -17 201 -29 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -8 201 -28 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -3 201 -34 run function rlk:room/prop/sd_bush
return 3
