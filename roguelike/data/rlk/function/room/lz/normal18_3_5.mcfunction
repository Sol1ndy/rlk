# 구역 건설 (normal18_3, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -6 200 10 -5 200 13 minecraft:sandstone
execute if score #zs room matches 2 run fill -8 200 11 -5 200 12 minecraft:sand
execute if score #zs room matches 2 run fill -20 206 8 -20 207 8 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -20 209 7 -20 210 12 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 205 10 -20 208 13 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 205 2 -20 205 6 minecraft:terracotta
execute if score #zs room matches 2 run fill -1 208 4 -1 208 6 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 205 14 -1 205 18 minecraft:terracotta
execute if score #zs room matches 2 run fill -1 203 2 -1 204 4 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 208 15 -1 210 19 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -1 201 5 -1 201 7 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -17 205 0 -13 206 0 minecraft:sandstone
execute if score #zs room matches 2 run fill -13 207 0 -9 210 0 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -12 207 0 -8 208 0 minecraft:sandstone
execute if score #zs room matches 2 run fill -8 203 19 -3 204 19 minecraft:sandstone
execute if score #zs room matches 2 run fill -12 209 19 -7 210 19 minecraft:sandstone
execute if score #zs room matches 2 run fill -13 201 19 -8 204 19 minecraft:terracotta
execute if score #zs room matches 2 run fill -5 207 19 -2 209 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -3 205 19 -2 208 19 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -6 209 19 -5 210 19 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -16 201 13 -16 201 14 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 14 -17 201 14 minecraft:red_sand
execute if score #zs room matches 2 run fill -15 201 14 -15 201 14 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 15 -18 201 15 minecraft:red_sand
execute if score #zs room matches 2 run fill -14 201 15 -12 201 15 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 16 -19 201 16 minecraft:red_sand
execute if score #zs room matches 2 run fill -13 201 16 -12 201 16 minecraft:red_sand
execute if score #zs room matches 2 run fill -12 201 17 -12 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -11 201 18 -11 201 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -17 201 15 -15 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill -17 202 15 -15 202 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -18 201 16 -18 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill -18 202 16 -18 202 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -14 201 16 -14 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill -14 202 16 -14 202 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -19 201 17 -19 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill -19 202 17 -19 202 18 minecraft:red_sand
execute if score #zs room matches 2 run fill -13 201 17 -13 201 18 minecraft:sandstone
execute if score #zs room matches 2 run fill -13 202 17 -13 202 18 minecraft:red_sand
execute if score #zs room matches 2 positioned -15 201 8 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -5 201 16 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 2 positioned -19 201 11 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned -2 201 3 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -19 201 8 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -5 201 13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -19 201 3 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -17 203 16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -15 201 10 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -17 203 15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -5 201 9 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -4 201 15 run function rlk:room/prop/sd_dry
return 3
