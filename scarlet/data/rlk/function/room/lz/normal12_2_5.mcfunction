# 구역 건설 (normal12_2, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:red_sand
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -14 200 -3 -11 200 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill -11 200 -3 -8 200 -2 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 201 -16 -20 201 -16 minecraft:terracotta
execute if score #zs room matches 1 run fill -20 201 -11 -20 204 -8 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -20 205 -16 -20 206 -15 minecraft:sandstone
execute if score #zs room matches 1 run fill -20 208 -15 -20 210 -15 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -1 205 -7 -1 208 -6 minecraft:sandstone
execute if score #zs room matches 1 run fill -1 206 -14 -1 208 -10 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -1 208 -17 -1 209 -15 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -1 201 -2 -1 202 -1 minecraft:terracotta
execute if score #zs room matches 1 run fill -1 201 -6 -1 201 -1 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -13 201 -20 -11 202 -20 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -9 203 -20 -9 206 -20 minecraft:terracotta
execute if score #zs room matches 1 run fill -3 205 -20 -3 207 -20 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -7 204 -1 -5 207 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -13 208 -1 -8 208 -1 minecraft:sandstone
execute if score #zs room matches 1 run fill -6 204 -1 -6 206 -1 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -14 209 -1 -13 210 -1 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 1 run fill -18 201 -19 -16 201 -19 minecraft:red_sand
execute if score #zs room matches 1 run fill -10 201 -19 -10 201 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 -18 -15 201 -18 minecraft:red_sand
execute if score #zs room matches 1 run fill -14 201 -17 -14 201 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 -15 -11 201 -15 minecraft:red_sand
execute if score #zs room matches 1 run fill -15 201 -19 -11 201 -19 minecraft:sandstone
execute if score #zs room matches 1 run fill -15 202 -19 -11 202 -19 minecraft:red_sand
execute if score #zs room matches 1 run fill -14 201 -18 -11 201 -18 minecraft:sandstone
execute if score #zs room matches 1 run fill -14 202 -18 -11 202 -18 minecraft:red_sand
execute if score #zs room matches 1 run fill -13 201 -17 -11 201 -16 minecraft:sandstone
execute if score #zs room matches 1 run fill -13 202 -17 -11 202 -16 minecraft:red_sand
execute if score #zs room matches 1 run fill -8 186 -20 -1 199 -16 minecraft:sandstone
execute if score #zs room matches 1 run fill -7 186 -19 -2 186 -17 minecraft:sandstone
execute if score #zs room matches 1 run fill -7 187 -19 -2 188 -17 minecraft:sand
execute if score #zs room matches 2 run fill -7 189 -19 -2 201 -17 minecraft:air
execute if score #zs room matches 3 positioned -5 201 -16 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 3 positioned -15 201 -16 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 3 positioned -2 201 -12 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 3 positioned -17 201 -4 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 3 positioned -16 201 -11 run function rlk:room/prop/sd_ruin_z
execute if score #zs room matches 3 positioned -9 201 -17 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -7 201 -13 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -9 201 -11 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -7 201 -7 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -15 201 -6 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -9 201 -8 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned -17 201 -7 run function rlk:room/prop/sd_dry
return 4
