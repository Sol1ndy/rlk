# 구역 건설 (normal4_6, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -17 200 -3 -13 200 -2 minecraft:sand
execute if score #zs room matches 2 run fill -10 200 -18 -9 200 -16 minecraft:sand
execute if score #zs room matches 2 run fill -4 200 -16 -2 200 -13 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 210 -3 -20 210 -2 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -20 201 -11 -20 201 -7 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -20 202 -19 -20 203 -17 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 209 -11 -20 210 -6 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 203 -10 -20 203 -5 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 206 -7 -1 206 -5 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 205 -12 -1 206 -12 minecraft:terracotta
execute if score #zs room matches 2 run fill -1 201 -4 -1 202 -2 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -1 202 -3 -1 203 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -10 204 -20 -7 207 -20 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -11 203 -20 -6 204 -20 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill -4 201 -20 -1 202 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill -9 206 -20 -7 207 -20 minecraft:sandstone
execute if score #zs room matches 2 run fill -6 206 -20 -2 207 -20 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -14 208 -20 -14 208 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -9 207 -1 -4 208 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -15 209 -1 -14 210 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -10 201 -1 -6 203 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -18 205 -1 -15 206 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 201 -1 -1 201 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -9 201 -5 -7 201 -2 minecraft:red_sand
execute if score #zs room matches 2 run fill -6 201 -4 -2 201 -2 minecraft:red_sand
execute if score #zs room matches 2 positioned -7 201 -17 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -16 201 -17 run function rlk:room/prop/sd_ruin_x
execute if score #zs room matches 2 positioned -11 201 -15 run function rlk:room/prop/sd_palm_b
execute if score #zs room matches 2 positioned -9 201 -16 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned -15 201 -5 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 2 positioned -19 201 -15 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -18 201 -16 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -9 201 -7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -14 201 -13 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned -2 201 -11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -7 201 -8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -7 201 -12 run function rlk:room/prop/sd_bush
return 3
