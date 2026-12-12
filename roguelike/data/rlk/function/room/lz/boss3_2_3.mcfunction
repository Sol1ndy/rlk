# 구역 건설 (boss3_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 5 run fill 27 200 -7 31 200 -6 minecraft:gravel
execute if score #zs room matches 5 run fill 6 200 -28 7 200 -25 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 10 200 -36 14 200 -34 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 18 200 -34 21 200 -31 minecraft:moss_block
execute if score #zs room matches 5 run fill 6 200 -6 10 200 -4 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 23 200 -17 27 200 -16 minecraft:moss_block
execute if score #zs room matches 5 run fill 2 200 -6 6 200 -3 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 0 209 -29 0 210 -27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 203 -36 0 205 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 0 202 -39 0 202 -34 minecraft:granite
execute if score #zs room matches 5 run fill 0 205 -37 0 208 -37 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 3 209 -40 5 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 -40 5 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 9 209 -40 12 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 209 -40 9 210 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 12 203 -40 12 206 -40 minecraft:granite
execute if score #zs room matches 5 run fill 8 210 -40 13 210 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 203 -8 0 203 -8 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 203 -11 0 204 -6 minecraft:andesite
execute if score #zs room matches 5 run fill 0 208 -7 0 210 -7 minecraft:granite
execute if score #zs room matches 5 run fill 10 206 -1 11 207 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 8 209 -1 10 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 14 209 -1 15 209 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 13 201 -1 13 201 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 -1 13 202 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 16 210 -1 17 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 208 -35 39 208 -34 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 39 210 -39 39 210 -35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 205 -37 39 208 -34 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 207 -39 39 208 -38 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 22 205 -40 26 206 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 33 209 -40 36 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 23 206 -40 26 208 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 36 210 -40 39 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 208 -40 20 208 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 206 -16 39 208 -13 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 203 -17 39 203 -16 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 209 -17 39 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 201 -18 39 204 -16 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 210 -8 39 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 207 -3 39 210 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 25 205 -1 28 205 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 27 206 -1 31 207 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 20 209 -1 22 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 32 208 -1 34 208 -1 minecraft:moss_block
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
execute if score #zs room matches 5 positioned 9 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 2 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 5 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 14 201 -5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 38 201 -12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 1 201 -14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 7 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 30 201 -25 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 12 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 34 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 6 201 -35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 15 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 13 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 12 201 -21 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 3 201 -27 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 18 201 -33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 21 201 -35 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 10 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 12 201 -21 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 26 201 -39 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 16 201 -24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 1 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 38 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 35 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 18 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 20 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 5 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 27 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 15 201 -28 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 30 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 7 201 -20 run function rlk:room/prop/p_grass
return 6
