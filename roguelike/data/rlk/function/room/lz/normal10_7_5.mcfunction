# 구역 건설 (normal10_7, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -9 200 -54 -7 200 -53 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -9 200 -53 -6 200 -51 minecraft:sandstone
execute if score #zs room matches 2 run fill -9 200 -47 -8 200 -44 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -14 200 -48 -10 200 -47 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 201 -45 -20 204 -43 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 207 -49 -20 209 -44 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 201 -55 -20 201 -54 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -20 202 -43 -20 203 -41 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 210 -59 -1 210 -54 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -1 209 -45 -1 210 -43 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -1 205 -41 -1 208 -41 minecraft:terracotta
execute if score #zs room matches 2 run fill -1 204 -46 -1 204 -44 minecraft:terracotta
execute if score #zs room matches 2 run fill -1 204 -54 -1 205 -49 minecraft:terracotta
execute if score #zs room matches 2 run fill -16 201 -60 -11 204 -60 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -6 201 -60 -5 202 -60 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -10 210 -41 -8 210 -41 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -16 205 -41 -15 206 -41 minecraft:sandstone
execute if score #zs room matches 2 run fill -18 206 -41 -17 206 -41 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -7 203 -41 -2 206 -41 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -59 -14 201 -59 minecraft:red_sand
execute if score #zs room matches 2 run fill -14 201 -58 -14 201 -55 minecraft:red_sand
execute if score #zs room matches 2 run fill -13 201 -57 -13 201 -55 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -54 -15 201 -54 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -53 -18 201 -53 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 -52 -18 201 -52 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -47 -18 201 -46 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 -46 -17 201 -42 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -58 -15 201 -55 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 -58 -15 202 -55 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -54 -18 201 -54 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 -54 -18 202 -54 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 -45 -18 201 -42 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 -45 -18 202 -42 minecraft:red_sand
execute if score #zs room matches 2 positioned -19 201 -51 run function rlk:room/prop/sd_pots
execute if score #zs room matches 2 positioned -16 203 -57 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned -2 201 -55 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -12 201 -42 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -6 201 -44 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -2 201 -50 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -9 201 -53 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -10 201 -43 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -7 201 -55 run function rlk:room/prop/sd_dry
return 3
