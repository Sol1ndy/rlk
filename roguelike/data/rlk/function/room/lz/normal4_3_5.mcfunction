# 구역 건설 (normal4_3, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 19 -42 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -59 201 1 -42 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 1 -42 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -54 200 16 -52 200 18 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -44 200 1 -43 200 3 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -60 203 1 -60 205 1 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -60 205 5 -60 206 10 minecraft:sandstone
execute if score #zs room matches 2 run fill -60 210 2 -60 210 2 minecraft:sandstone
execute if score #zs room matches 2 run fill -60 206 18 -60 208 18 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -60 201 0 -60 202 0 minecraft:sandstone
execute if score #zs room matches 2 run fill -41 202 4 -41 202 9 minecraft:terracotta
execute if score #zs room matches 2 run fill -41 201 9 -41 202 11 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -41 207 10 -41 209 13 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -41 207 9 -41 210 14 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -45 202 0 -41 205 0 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -57 201 0 -55 201 0 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -47 204 0 -43 207 0 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -59 204 19 -54 207 19 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -53 205 19 -53 205 19 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -54 201 19 -52 202 19 minecraft:terracotta
execute if score #zs room matches 2 run fill -48 206 19 -43 206 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -44 206 19 -42 206 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 0 -42 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 19 -42 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 1 -42 210 18 minecraft:air
execute if score #zs room matches 2 run fill -58 201 10 -56 201 13 minecraft:red_sand
execute if score #zs room matches 2 run fill -55 201 11 -55 201 13 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 14 -57 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -44 201 16 -42 201 16 minecraft:red_sand
execute if score #zs room matches 2 run fill -44 201 17 -44 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -43 201 17 -42 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill -43 202 17 -42 202 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 12 -59 206 13 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -59 207 12 -59 207 13 minecraft:red_sand
execute if score #zs room matches 2 run fill -59 201 10 -59 206 11 minecraft:terracotta
execute if score #zs room matches 2 run fill -59 207 10 -59 207 11 minecraft:red_sand
execute if score #zs room matches 2 positioned -45 201 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -50 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -42 203 18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -46 201 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -45 201 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock -59 208 11 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock -59 208 13 minecraft:dead_bush keep
return 3
