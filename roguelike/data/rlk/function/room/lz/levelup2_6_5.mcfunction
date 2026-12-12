# 구역 건설 (levelup2_6, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 -19 -42 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -42 209 -1 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 19 -42 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -59 201 0 -42 208 18 minecraft:air
execute if score #zs room matches 1 run fill -59 209 0 -42 209 18 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -52 200 1 -51 200 2 minecraft:sand
execute if score #zs room matches 1 run fill -59 200 -3 -57 200 -2 minecraft:sand
execute if score #zs room matches 1 run fill -52 200 15 -49 200 17 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -51 200 -11 -48 200 -8 minecraft:sand
execute if score #zs room matches 1 run fill -43 200 11 -42 200 13 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -60 207 -15 -60 209 -14 minecraft:sandstone
execute if score #zs room matches 1 run fill -41 203 -11 -41 206 -8 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -41 201 -20 -41 201 -18 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -41 204 -8 -41 205 -6 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -41 201 -6 -41 203 -2 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -45 205 -20 -41 207 -20 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -47 210 -20 -45 210 -20 minecraft:terracotta
execute if score #zs room matches 1 run fill -59 201 -20 -56 201 -20 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -59 207 -20 -57 208 -20 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -47 210 -20 -44 210 -20 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -48 201 -20 -43 203 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill -60 206 13 -60 209 17 minecraft:terracotta
execute if score #zs room matches 1 run fill -60 208 13 -60 210 15 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -60 206 1 -60 209 3 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -41 206 4 -41 208 9 minecraft:sandstone
execute if score #zs room matches 1 run fill -41 201 5 -41 202 10 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -43 210 19 -43 210 19 minecraft:sandstone
execute if score #zs room matches 1 run fill -54 209 19 -53 210 19 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -46 203 19 -45 204 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -49 210 19 -44 210 19 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -46 208 19 -45 209 19 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 -19 -42 210 -1 minecraft:air
execute if score #zs room matches 1 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 19 -42 210 19 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -59 210 0 -42 210 18 minecraft:air
execute if score #zs room matches 1 run fill -46 201 -7 -42 201 -7 minecraft:red_sand
execute if score #zs room matches 1 run fill -47 201 -6 -47 201 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -46 201 -5 -46 201 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -45 201 -4 -45 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -44 201 -1 -42 201 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 5 -52 201 6 minecraft:red_sand
execute if score #zs room matches 1 run fill -51 201 6 -50 201 6 minecraft:red_sand
execute if score #zs room matches 1 run fill -52 201 7 -52 201 13 minecraft:red_sand
execute if score #zs room matches 1 run fill -56 201 13 -53 201 13 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 14 -57 201 15 minecraft:red_sand
execute if score #zs room matches 1 run fill -46 201 -6 -42 201 -6 minecraft:sandstone
execute if score #zs room matches 1 run fill -46 202 -6 -42 202 -6 minecraft:red_sand
execute if score #zs room matches 1 run fill -45 201 -5 -45 201 -5 minecraft:sandstone
execute if score #zs room matches 1 run fill -45 202 -5 -45 202 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -44 201 -4 -44 201 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill -44 202 -4 -44 202 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -43 201 -2 -42 201 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill -43 202 -2 -42 202 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -59 201 7 -58 201 13 minecraft:sandstone
execute if score #zs room matches 1 run fill -59 202 7 -58 202 13 minecraft:red_sand
execute if score #zs room matches 1 run fill -55 201 7 -53 201 12 minecraft:sandstone
execute if score #zs room matches 1 run fill -55 202 7 -53 202 12 minecraft:red_sand
execute if score #zs room matches 1 run fill -57 201 9 -56 201 12 minecraft:sandstone
execute if score #zs room matches 1 run fill -57 202 9 -56 202 12 minecraft:red_sand
execute if score #zs room matches 1 run fill -57 201 13 -57 201 13 minecraft:sandstone
execute if score #zs room matches 1 run fill -57 202 13 -57 202 13 minecraft:red_sand
execute if score #zs room matches 1 run fill -44 201 -5 -42 202 -5 minecraft:sandstone
execute if score #zs room matches 1 run fill -44 203 -5 -42 203 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -43 201 -4 -42 202 -3 minecraft:sandstone
execute if score #zs room matches 1 run fill -43 203 -4 -42 203 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill -57 201 7 -56 207 8 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -57 208 7 -56 208 8 minecraft:red_sand
execute if score #zs room matches 1 run fill -53 186 -14 -41 199 -9 minecraft:sandstone
execute if score #zs room matches 1 run fill -50 186 8 -41 199 12 minecraft:sandstone
execute if score #zs room matches 1 run fill -52 186 -13 -42 186 -10 minecraft:sandstone
execute if score #zs room matches 1 run fill -52 187 -13 -42 188 -10 minecraft:sand
execute if score #zs room matches 1 run fill -52 189 -13 -42 201 -10 minecraft:air
execute if score #zs room matches 1 run fill -49 186 9 -42 186 11 minecraft:sandstone
execute if score #zs room matches 1 run fill -49 187 9 -42 188 11 minecraft:sand
execute if score #zs room matches 2 run fill -49 189 9 -42 201 11 minecraft:air
execute if score #zs room matches 3 positioned -59 201 -13 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 4 positioned -57 201 -9 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 5 positioned -50 201 11 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 6 positioned -55 203 10 run function rlk:room/prop/sd_rock
execute if score #zs room matches 6 positioned -48 201 -9 run function rlk:room/prop/sd_rock
execute if score #zs room matches 6 positioned -53 201 -10 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 6 positioned -47 201 5 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 6 positioned -52 201 -10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -58 202 14 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -50 201 -10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned -44 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -54 203 8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -55 201 -1 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned -47 201 -7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -44 201 6 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned -53 203 11 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned -47 201 7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 6 positioned -55 201 -19 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 positioned -51 201 8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 6 run setblock -57 209 7 minecraft:dead_bush keep
execute if score #zs room matches 6 run setblock -56 209 8 minecraft:dead_bush keep
return 7
