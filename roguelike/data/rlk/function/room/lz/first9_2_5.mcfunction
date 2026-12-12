# 구역 건설 (first9_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -39 200 6 -37 200 9 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -30 200 6 -29 200 9 minecraft:sand
execute if score #zs room matches 1 run fill -40 209 7 -40 210 10 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -40 204 15 -40 206 18 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -40 210 19 -40 210 19 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -40 209 7 -40 210 10 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -40 207 4 -40 208 6 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -40 205 2 -40 207 3 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -21 203 1 -21 205 1 minecraft:terracotta
execute if score #zs room matches 1 run fill -21 207 15 -21 207 19 minecraft:sandstone
execute if score #zs room matches 1 run fill -34 207 0 -33 207 0 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -39 208 0 -35 210 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -28 210 19 -26 210 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -29 206 19 -29 208 19 minecraft:terracotta
execute if score #zs room matches 1 run fill -40 202 19 -40 203 19 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 1 run fill -34 201 15 -27 201 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 16 -33 201 16 minecraft:red_sand
execute if score #zs room matches 1 run fill -27 201 16 -26 201 16 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 17 -34 201 18 minecraft:red_sand
execute if score #zs room matches 1 run fill -26 201 17 -26 201 18 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 18 -33 201 18 minecraft:red_sand
execute if score #zs room matches 1 run fill -27 201 18 -27 201 18 minecraft:red_sand
execute if score #zs room matches 1 run fill -32 201 16 -28 201 18 minecraft:sandstone
execute if score #zs room matches 1 run fill -32 202 16 -28 202 18 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 17 -33 201 17 minecraft:sandstone
execute if score #zs room matches 1 run fill -33 202 17 -33 202 17 minecraft:red_sand
execute if score #zs room matches 1 run fill -27 201 17 -27 201 17 minecraft:sandstone
execute if score #zs room matches 1 run fill -27 202 17 -27 202 17 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 186 9 -36 199 19 minecraft:sandstone
execute if score #zs room matches 1 run fill -39 186 10 -37 186 18 minecraft:sandstone
execute if score #zs room matches 1 run fill -39 187 10 -37 188 18 minecraft:sand
execute if score #zs room matches 2 run fill -39 189 10 -37 201 18 minecraft:air
execute if score #zs room matches 3 positioned -27 201 5 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 3 positioned -39 201 7 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 3 positioned -32 201 4 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 3 positioned -28 203 18 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 3 positioned -25 201 9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned -29 202 15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -35 201 4 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned -34 201 4 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned -33 202 15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -31 201 11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -35 201 15 run function rlk:room/prop/sd_bush
return 4
