# 구역 건설 (normal15_1, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -1 -2 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -14 200 -14 -12 200 -13 minecraft:sandstone
execute if score #zs room matches 2 run fill -11 200 -10 -8 200 -9 minecraft:sand
execute if score #zs room matches 2 run fill -20 209 -8 -20 210 -4 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -20 202 -5 -20 203 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -20 206 -19 -20 206 -15 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 209 -12 -20 209 -8 minecraft:terracotta
execute if score #zs room matches 2 run fill -20 209 -11 -20 210 -6 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -1 201 -20 -1 203 -17 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill -1 205 -12 -1 206 -7 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 204 -18 -1 204 -17 minecraft:terracotta
execute if score #zs room matches 2 run fill -1 206 -9 -1 209 -8 minecraft:sandstone
execute if score #zs room matches 2 run fill -1 206 -14 -1 209 -11 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -1 202 -15 -1 202 -15 minecraft:sandstone
execute if score #zs room matches 2 run fill -15 209 -20 -12 209 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -9 207 -20 -5 208 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -10 209 -20 -5 210 -20 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -10 210 -1 -10 210 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill -5 209 -1 -1 209 -1 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill -19 209 -1 -14 210 -1 minecraft:terracotta
execute if score #zs room matches 2 run fill -15 207 -1 -13 208 -1 minecraft:red_sandstone
execute if score #zs room matches 2 run fill -11 205 -1 -7 205 -1 minecraft:sandstone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -3 -18 201 -2 minecraft:red_sand
execute if score #zs room matches 2 positioned -17 201 -5 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned -14 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -7 201 -18 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -19 201 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -17 201 -12 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -5 201 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -3 201 -4 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned -6 201 -3 run function rlk:room/prop/sd_dry
return 3
