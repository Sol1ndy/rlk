# 구역 건설 (normal21_7, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -41 -41 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -59 -41 208 -42 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -41 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -60 -21 200 -41 minecraft:red_sand
execute if score #zs room matches 2 run fill -21 201 -60 -21 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -40 201 -60 -22 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -40 201 -41 -22 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -40 201 -59 -22 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -59 -22 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -56 200 -53 -55 200 -52 minecraft:sandstone
execute if score #zs room matches 3 run fill -38 200 -53 -34 200 -51 minecraft:smooth_sandstone
execute if score #zs room matches 3 run fill -60 209 -51 -60 209 -49 minecraft:chiseled_sandstone
execute if score #zs room matches 3 run fill -60 204 -47 -60 206 -46 minecraft:terracotta
execute if score #zs room matches 3 run fill -60 202 -52 -60 203 -51 minecraft:terracotta
execute if score #zs room matches 3 run fill -60 208 -50 -60 208 -45 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill -60 201 -52 -60 201 -49 minecraft:sandstone
execute if score #zs room matches 3 run fill -60 201 -46 -60 201 -42 minecraft:red_sandstone
execute if score #zs room matches 3 run fill -46 209 -60 -41 210 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -58 204 -60 -54 204 -60 minecraft:sandstone
execute if score #zs room matches 3 run fill -41 203 -60 -41 204 -60 minecraft:sandstone
execute if score #zs room matches 3 run fill -47 207 -60 -47 209 -60 minecraft:chiseled_sandstone
execute if score #zs room matches 3 run fill -56 207 -41 -53 209 -41 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill -53 207 -41 -48 207 -41 minecraft:terracotta
execute if score #zs room matches 3 run fill -49 201 -41 -48 201 -41 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -46 206 -41 -41 206 -41 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill -21 204 -52 -21 205 -50 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill -21 210 -45 -21 210 -42 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -21 207 -57 -21 208 -52 minecraft:red_sandstone
execute if score #zs room matches 3 run fill -21 208 -56 -21 209 -52 minecraft:terracotta
execute if score #zs room matches 3 run fill -32 205 -60 -27 205 -60 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill -25 201 -60 -24 202 -60 minecraft:sandstone
execute if score #zs room matches 3 run fill -26 202 -60 -25 204 -60 minecraft:sandstone
execute if score #zs room matches 3 run fill -30 205 -60 -29 205 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -33 201 -60 -32 202 -60 minecraft:chiseled_sandstone
execute if score #zs room matches 3 run fill -26 201 -41 -22 202 -41 minecraft:cut_sandstone
execute if score #zs room matches 3 run fill -33 210 -41 -33 210 -41 minecraft:red_sandstone
execute if score #zs room matches 3 run fill -38 202 -41 -37 202 -41 minecraft:terracotta
execute if score #zs room matches 3 run fill -35 210 -41 -33 210 -41 minecraft:terracotta
execute if score #zs room matches 3 run fill -24 209 -41 -21 210 -41 minecraft:orange_terracotta
execute if score #zs room matches 3 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -41 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -59 -41 210 -42 minecraft:air
execute if score #zs room matches 3 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -41 -22 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -59 -22 210 -42 minecraft:air
execute if score #zs room matches 3 run fill -46 201 -58 -44 201 -58 minecraft:red_sand
execute if score #zs room matches 3 run fill -48 201 -57 -47 201 -57 minecraft:red_sand
execute if score #zs room matches 3 run fill -43 201 -57 -42 201 -57 minecraft:red_sand
execute if score #zs room matches 3 run fill -48 201 -56 -48 201 -56 minecraft:red_sand
execute if score #zs room matches 3 run fill -42 201 -56 -42 201 -55 minecraft:red_sand
execute if score #zs room matches 3 run fill -49 201 -55 -49 201 -53 minecraft:red_sand
execute if score #zs room matches 3 run fill -44 201 -55 -43 201 -55 minecraft:red_sand
execute if score #zs room matches 3 run fill -41 201 -55 -41 201 -55 minecraft:red_sand
execute if score #zs room matches 3 run fill -47 201 -54 -45 201 -54 minecraft:red_sand
execute if score #zs room matches 3 run fill -48 201 -53 -48 201 -51 minecraft:red_sand
execute if score #zs room matches 3 run fill -32 201 -48 -31 201 -42 minecraft:red_sand
execute if score #zs room matches 3 run fill -30 201 -47 -30 201 -42 minecraft:red_sand
execute if score #zs room matches 3 run fill -59 201 -46 -59 201 -44 minecraft:red_sand
execute if score #zs room matches 3 run fill -35 201 -46 -33 201 -42 minecraft:red_sand
execute if score #zs room matches 3 run fill -41 201 -45 -36 201 -43 minecraft:red_sand
execute if score #zs room matches 3 run fill -29 201 -44 -29 201 -42 minecraft:red_sand
execute if score #zs room matches 3 run fill -40 201 -42 -36 201 -42 minecraft:red_sand
execute if score #zs room matches 3 run fill -28 201 -42 -28 201 -42 minecraft:red_sand
execute if score #zs room matches 3 run fill -46 201 -57 -44 201 -57 minecraft:sandstone
execute if score #zs room matches 3 run fill -46 202 -57 -44 202 -57 minecraft:red_sand
execute if score #zs room matches 3 run fill -47 201 -56 -47 201 -55 minecraft:sandstone
execute if score #zs room matches 3 run fill -47 202 -56 -47 202 -55 minecraft:red_sand
execute if score #zs room matches 3 run fill -44 201 -56 -43 201 -56 minecraft:sandstone
execute if score #zs room matches 3 run fill -44 202 -56 -43 202 -56 minecraft:red_sand
execute if score #zs room matches 3 run fill -48 201 -55 -48 201 -54 minecraft:sandstone
execute if score #zs room matches 3 run fill -48 202 -55 -48 202 -54 minecraft:red_sand
execute if score #zs room matches 3 run fill -46 201 -55 -45 201 -55 minecraft:sandstone
execute if score #zs room matches 3 run fill -46 202 -55 -45 202 -55 minecraft:red_sand
execute if score #zs room matches 3 run fill -58 201 -45 -58 201 -45 minecraft:sandstone
execute if score #zs room matches 3 run fill -58 202 -45 -58 202 -45 minecraft:red_sand
execute if score #zs room matches 3 run fill -58 201 -44 -58 201 -44 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -58 202 -44 -58 202 -44 minecraft:red_sand
execute if score #zs room matches 3 run fill -58 201 -46 -58 201 -46 minecraft:terracotta
execute if score #zs room matches 3 run fill -58 202 -46 -58 202 -46 minecraft:red_sand
execute if score #zs room matches 3 run fill -46 201 -56 -45 202 -56 minecraft:sandstone
execute if score #zs room matches 3 run fill -46 203 -56 -45 203 -56 minecraft:red_sand
execute if score #zs room matches 3 run fill -57 201 -45 -57 202 -45 minecraft:sandstone
execute if score #zs room matches 3 run fill -57 203 -45 -57 203 -45 minecraft:red_sand
execute if score #zs room matches 3 run fill -57 201 -44 -57 202 -44 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -57 203 -44 -57 203 -44 minecraft:red_sand
execute if score #zs room matches 3 run fill -57 201 -46 -57 202 -46 minecraft:terracotta
execute if score #zs room matches 3 run fill -57 203 -46 -57 203 -46 minecraft:red_sand
execute if score #zs room matches 3 run fill -54 201 -48 -52 203 -42 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -54 204 -48 -52 204 -42 minecraft:red_sand
execute if score #zs room matches 3 run fill -56 201 -44 -55 203 -42 minecraft:smooth_red_sandstone
execute if score #zs room matches 3 run fill -56 204 -44 -55 204 -42 minecraft:red_sand
execute if score #zs room matches 3 run fill -56 201 -48 -55 203 -45 minecraft:terracotta
execute if score #zs room matches 3 run fill -56 204 -48 -55 204 -45 minecraft:red_sand
execute if score #zs room matches 3 positioned -59 201 -50 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 3 positioned -22 201 -42 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 3 positioned -46 201 -59 run function rlk:room/prop/sd_gate_x
execute if score #zs room matches 3 positioned -29 201 -47 run function rlk:room/prop/sd_rock
execute if score #zs room matches 3 positioned -49 201 -56 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -26 201 -50 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -34 201 -59 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -38 202 -42 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -29 201 -45 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned -35 202 -43 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -32 202 -43 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -41 201 -58 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -40 202 -44 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -30 201 -57 run function rlk:room/prop/sd_dry
return 4
