# 구역 건설 (normal19_6, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 19 -42 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -59 201 1 -42 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 1 -42 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -47 200 3 -44 200 5 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -45 200 11 -43 200 14 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -60 207 2 -60 207 7 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -60 203 8 -60 206 11 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -60 207 5 -60 208 9 minecraft:sandstone
execute if score #zs room matches 2 run fill -60 201 16 -60 202 18 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -41 209 3 -41 210 6 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -41 202 10 -41 205 11 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -41 209 0 -41 210 5 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -41 202 12 -41 204 13 minecraft:sandstone
execute if score #zs room matches 2 run fill -41 201 5 -41 203 8 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -54 206 0 -50 209 0 minecraft:sandstone
execute if score #zs room matches 2 run fill -48 202 0 -45 202 0 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -48 210 0 -45 210 0 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -53 204 0 -52 207 0 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -51 201 19 -46 201 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -41 209 19 -41 210 19 minecraft:terracotta
execute if score #zs room matches 2 run fill -49 202 19 -44 205 19 minecraft:sandstone
execute if score #zs room matches 2 run fill -59 201 19 -57 203 19 minecraft:sandstone
execute if score #zs room matches 2 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 0 -42 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 19 -42 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 1 -42 210 18 minecraft:air
execute if score #zs room matches 2 run fill -59 201 9 -57 201 9 minecraft:red_sand
execute if score #zs room matches 2 run fill -57 201 10 -56 201 10 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 11 -56 201 14 minecraft:red_sand
execute if score #zs room matches 2 run fill -57 201 14 -57 201 15 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 15 -58 201 15 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 10 -58 201 14 minecraft:sandstone
execute if score #zs room matches 2 run fill -59 202 10 -58 202 14 minecraft:red_sand
execute if score #zs room matches 2 run fill -57 201 11 -57 201 13 minecraft:sandstone
execute if score #zs room matches 2 run fill -57 202 11 -57 202 13 minecraft:red_sand
execute if score #zs room matches 2 run fill -51 201 3 -50 206 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -51 207 3 -50 207 4 minecraft:red_sand
execute if score #zs room matches 2 run fill -51 201 18 -51 206 18 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -51 207 18 -51 207 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -54 201 18 -52 206 18 minecraft:terracotta
execute if score #zs room matches 2 run fill -54 207 18 -52 207 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 3 -55 207 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -56 208 3 -55 208 4 minecraft:red_sand
execute if score #zs room matches 2 run fill -57 201 4 -57 207 5 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -57 208 4 -57 208 5 minecraft:red_sand
execute if score #zs room matches 2 run fill -56 201 5 -56 207 5 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -56 208 5 -56 208 5 minecraft:red_sand
execute if score #zs room matches 2 positioned -50 201 15 run function rlk:room/prop/sd_pots
execute if score #zs room matches 2 positioned -57 203 12 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -47 201 1 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 2 positioned -51 201 8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -57 203 13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -58 201 7 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -45 201 1 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -50 201 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -54 201 16 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -45 201 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock -56 209 4 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -55 209 3 minecraft:dead_bush keep
return 3
