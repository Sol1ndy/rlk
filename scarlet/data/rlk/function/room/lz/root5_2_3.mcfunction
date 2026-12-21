# 구역 건설 (root5_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 20 -2 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 39 -2 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 21 -2 208 38 minecraft:air
execute if score #zs room matches 2 run fill -19 209 21 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 26 -9 200 29 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -9 200 28 -7 200 31 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 31 -20 210 36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 20 -20 210 25 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 34 -20 210 36 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 205 33 -20 205 34 minecraft:granite
execute if score #zs room matches 2 run fill -20 206 33 -20 207 37 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 207 34 -1 208 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 207 22 -1 210 24 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 202 24 -1 204 26 minecraft:granite
execute if score #zs room matches 2 run fill -1 204 24 -1 207 27 minecraft:tuff
execute if score #zs room matches 2 run fill -1 204 34 -1 205 35 minecraft:granite
execute if score #zs room matches 2 run fill -20 209 20 -20 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 20 -15 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -15 206 20 -14 209 20 minecraft:andesite
execute if score #zs room matches 2 run fill -8 207 20 -7 208 20 minecraft:andesite
execute if score #zs room matches 2 run fill -14 209 39 -11 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -15 204 39 -11 204 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -3 202 39 -2 205 39 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 20 -2 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 21 -2 210 38 minecraft:air
execute if score #zs room matches 2 run fill -4 201 21 -3 201 22 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 22 -2 201 22 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 23 -4 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 26 -5 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 26 -3 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 27 -2 201 30 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 23 -2 201 25 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 23 -2 202 25 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 26 -2 201 26 minecraft:dirt
execute if score #zs room matches 2 run fill -2 202 26 -2 202 26 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 38 -12 206 38 minecraft:andesite
execute if score #zs room matches 2 run fill -12 207 38 -12 207 38 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 37 -12 206 37 minecraft:stone
execute if score #zs room matches 2 run fill -15 207 37 -12 207 37 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 38 -13 206 38 minecraft:stone
execute if score #zs room matches 2 run fill -15 207 38 -13 207 38 minecraft:podzol
execute if score #zs room matches 2 positioned -19 201 26 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 2 positioned -13 201 21 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -19 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -7 201 35 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -18 201 30 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -5 201 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -4 201 27 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -14 201 24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -4 202 25 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 run setblock -15 208 38 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -14 208 37 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -13 208 38 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -12 208 37 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -12 208 38 minecraft:short_grass keep
return 3
