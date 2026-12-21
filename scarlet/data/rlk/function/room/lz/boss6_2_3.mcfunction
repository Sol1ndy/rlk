# 구역 건설 (boss6_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -1 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -20 19 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -20 19 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -40 38 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -39 38 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -39 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 36 200 -39 37 200 -36 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 200 -33 20 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 17 200 -15 18 200 -14 minecraft:gravel
execute if score #zs room matches 5 run fill 21 200 -25 22 200 -22 minecraft:moss_block
execute if score #zs room matches 5 run fill 16 200 -29 17 200 -28 minecraft:gravel
execute if score #zs room matches 5 run fill 24 200 -11 25 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 32 200 -4 34 200 -2 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 204 -32 0 204 -28 minecraft:andesite
execute if score #zs room matches 5 run fill 0 210 -28 0 210 -28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 -24 0 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 205 -40 0 205 -36 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 0 210 -28 0 210 -24 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 4 208 -40 6 210 -40 minecraft:tuff
execute if score #zs room matches 5 run fill 18 209 -40 18 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 16 208 -40 18 210 -40 minecraft:granite
execute if score #zs room matches 5 run fill 9 202 -40 13 204 -40 minecraft:granite
execute if score #zs room matches 5 run fill 0 207 -12 0 208 -10 minecraft:tuff
execute if score #zs room matches 5 run fill 0 206 -12 0 206 -10 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 0 209 -8 0 209 -8 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 0 210 -17 0 210 -13 minecraft:moss_block
execute if score #zs room matches 5 run fill 4 202 -1 4 204 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 4 209 -1 4 209 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 7 210 -1 12 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 1 209 -1 6 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 -27 39 210 -27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 -32 39 210 -30 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 205 -29 39 207 -29 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 39 205 -28 39 208 -28 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 203 -29 39 205 -26 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 202 -39 39 203 -34 minecraft:moss_block
execute if score #zs room matches 5 run fill 33 208 -40 33 208 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 25 204 -40 28 206 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 25 204 -40 26 205 -40 minecraft:tuff
execute if score #zs room matches 5 run fill 34 206 -40 36 209 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 39 202 -20 39 205 -16 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 202 -19 39 205 -19 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 39 208 -3 39 209 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 35 203 -1 39 206 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 202 -1 25 205 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 34 202 -1 39 204 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 33 201 -1 37 201 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 204 -1 25 207 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 19 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -1 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -20 19 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -39 38 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 5 positioned 35 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 14 201 -6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 15 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 7 201 -21 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 20 201 -21 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 35 201 -6 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 5 201 -33 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 36 201 -9 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 2 201 -9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 27 201 -20 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 20 201 -33 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 21 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 7 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 33 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 36 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 7 201 -26 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 31 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 26 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 5 201 -23 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 21 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 37 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 26 201 -32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 29 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 23 201 -23 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 31 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 24 201 -6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 4 201 -35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 20 201 -18 run function rlk:room/prop/p_grass
return 6
