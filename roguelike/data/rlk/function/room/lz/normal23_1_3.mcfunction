# 구역 건설 (normal23_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 2 -9 200 4 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -8 200 8 -4 200 9 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 206 9 -20 206 9 minecraft:andesite
execute if score #zs room matches 2 run fill -20 206 10 -20 208 14 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 210 13 -20 210 16 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 207 9 -1 207 10 minecraft:andesite
execute if score #zs room matches 2 run fill -1 210 17 -1 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 2 -1 210 6 minecraft:andesite
execute if score #zs room matches 2 run fill -8 206 0 -5 207 0 minecraft:andesite
execute if score #zs room matches 2 run fill -4 209 0 -3 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 210 0 -16 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -5 208 0 -2 210 0 minecraft:andesite
execute if score #zs room matches 2 run fill -5 202 19 -4 202 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -10 209 19 -6 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -14 210 19 -10 210 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -4 201 1 -2 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 8 -17 205 9 minecraft:andesite
execute if score #zs room matches 2 run fill -18 206 8 -17 206 9 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 8 -19 205 10 minecraft:stone
execute if score #zs room matches 2 run fill -19 206 8 -19 206 10 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 10 -17 205 10 minecraft:stone
execute if score #zs room matches 2 run fill -18 206 10 -17 206 10 minecraft:podzol
execute if score #zs room matches 2 positioned -5 201 16 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -5 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -9 201 12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -8 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -6 201 15 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -18 201 1 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -10 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -6 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -12 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -7 201 1 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 run setblock -18 207 8 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -18 207 9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -18 207 10 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -17 207 8 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -17 207 9 minecraft:azalea_leaves[persistent=true] keep
return 3
