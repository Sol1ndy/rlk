# 구역 건설 (first4_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -28 200 10 -27 200 11 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -40 208 3 -40 210 6 minecraft:sandstone
execute if score #zs room matches 2 run fill -40 204 0 -40 206 5 minecraft:terracotta
execute if score #zs room matches 2 run fill -40 210 13 -40 210 18 minecraft:terracotta
execute if score #zs room matches 2 run fill -40 206 15 -40 206 15 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -21 210 9 -21 210 11 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -21 203 15 -21 205 17 minecraft:terracotta
execute if score #zs room matches 2 run fill -21 202 4 -21 204 9 minecraft:sandstone
execute if score #zs room matches 2 run fill -21 208 14 -21 208 14 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -26 203 0 -24 206 0 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -37 203 0 -33 203 0 minecraft:sandstone
execute if score #zs room matches 2 run fill -32 203 0 -30 205 0 minecraft:sandstone
execute if score #zs room matches 2 run fill -23 201 0 -23 202 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -29 209 0 -27 210 0 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -26 202 19 -21 205 19 minecraft:sandstone
execute if score #zs room matches 2 run fill -39 208 19 -35 208 19 minecraft:terracotta
execute if score #zs room matches 2 run fill -28 210 19 -24 210 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -40 208 19 -37 208 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -31 201 1 -30 201 1 minecraft:red_sand
execute if score #zs room matches 2 run fill -24 201 1 -23 201 1 minecraft:red_sand
execute if score #zs room matches 2 run fill -30 201 2 -30 201 3 minecraft:red_sand
execute if score #zs room matches 2 run fill -24 201 2 -24 201 3 minecraft:red_sand
execute if score #zs room matches 2 run fill -29 201 3 -29 201 4 minecraft:red_sand
execute if score #zs room matches 2 run fill -26 201 3 -25 201 3 minecraft:red_sand
execute if score #zs room matches 2 run fill -28 201 4 -27 201 4 minecraft:red_sand
execute if score #zs room matches 2 run fill -27 201 5 -27 201 5 minecraft:red_sand
execute if score #zs room matches 2 run fill -29 201 15 -27 201 15 minecraft:red_sand
execute if score #zs room matches 2 run fill -29 201 16 -28 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -26 201 16 -22 201 16 minecraft:red_sand
execute if score #zs room matches 2 run fill -29 201 1 -25 201 2 minecraft:sandstone
execute if score #zs room matches 2 run fill -29 202 1 -25 202 2 minecraft:red_sand
execute if score #zs room matches 2 run fill -28 201 3 -27 201 3 minecraft:sandstone
execute if score #zs room matches 2 run fill -28 202 3 -27 202 3 minecraft:red_sand
execute if score #zs room matches 2 run fill -27 201 16 -27 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill -27 202 16 -27 202 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -26 201 17 -22 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill -26 202 17 -22 202 18 minecraft:red_sand
execute if score #zs room matches 2 positioned -37 201 1 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 2 positioned -33 201 3 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned -32 201 16 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -34 201 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -30 201 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -22 201 3 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -23 201 9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -23 201 15 run function rlk:room/prop/sd_dry
return 3
