# 구역 건설 (normal14_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -16 200 -17 -15 200 -14 minecraft:sand
execute if score #zs room matches 1 run fill -5 200 -18 -3 200 -15 minecraft:sand
execute if score #zs room matches 1 run fill -15 200 -18 -14 200 -17 minecraft:sand
execute if score #zs room matches 1 run fill -20 205 -5 -20 205 -4 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -20 202 -7 -20 203 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -20 209 -16 -20 210 -11 minecraft:terracotta
execute if score #zs room matches 1 run fill -1 209 -6 -1 210 -3 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -1 204 -15 -1 207 -14 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -1 207 -10 -1 208 -8 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -1 205 -4 -1 207 -2 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -1 206 -20 -1 207 -19 minecraft:terracotta
execute if score #zs room matches 1 run fill -12 210 -20 -7 210 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill -7 206 -20 -4 209 -20 minecraft:sandstone
execute if score #zs room matches 1 run fill -15 210 -20 -10 210 -20 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -4 203 -20 -2 203 -20 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -20 208 -1 -19 209 -1 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -17 209 -1 -17 210 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill -12 208 -1 -9 210 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -8 207 -1 -3 209 -1 minecraft:terracotta
execute if score #zs room matches 1 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 1 run fill -10 201 -5 -7 201 -5 minecraft:red_sand
execute if score #zs room matches 1 run fill -11 201 -4 -9 201 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill -6 201 -4 -2 201 -4 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 -3 -10 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -2 201 -3 -2 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 -2 -9 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -3 201 -2 -3 201 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 201 -4 -7 201 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill -8 202 -4 -7 202 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -9 201 -3 -9 201 -3 minecraft:sandstone
execute if score #zs room matches 1 run fill -9 202 -3 -9 202 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill -6 201 -3 -3 201 -3 minecraft:sandstone
execute if score #zs room matches 1 run fill -6 202 -3 -3 202 -3 minecraft:red_sand
execute if score #zs room matches 1 run fill -6 201 -2 -4 201 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill -6 202 -2 -4 202 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -17 201 -3 -14 206 -2 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -17 207 -3 -14 207 -2 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 186 -20 -16 199 -8 minecraft:sandstone
execute if score #zs room matches 1 run fill -19 186 -19 -17 186 -9 minecraft:sandstone
execute if score #zs room matches 1 run fill -19 187 -19 -17 188 -9 minecraft:sand
execute if score #zs room matches 2 run fill -19 189 -19 -17 201 -9 minecraft:air
execute if score #zs room matches 3 positioned -16 201 -9 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 3 positioned -11 201 -16 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 3 positioned -5 201 -19 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -15 201 -10 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned -7 201 -8 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -19 201 -2 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned -5 201 -11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -13 201 -5 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -5 201 -15 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -14 201 -9 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 run setblock -17 208 -3 minecraft:dead_bush keep
execute if score #zs room matches 3 run setblock -17 208 -2 minecraft:dead_bush keep
return 4
