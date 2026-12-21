# 구역 건설 (normal7_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -1 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -20 19 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 1 209 -20 19 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 3 200 -30 7 200 -29 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 8 200 -34 9 200 -31 minecraft:gravel
execute if score #zs room matches 4 run fill 24 200 -15 27 200 -12 minecraft:gravel
execute if score #zs room matches 4 run fill 2 200 -31 6 200 -30 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 2 200 -24 3 200 -21 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 9 200 -3 11 200 -2 minecraft:moss_block
execute if score #zs room matches 4 run fill 31 200 -6 34 200 -4 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 9 200 -22 10 200 -21 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 26 200 -14 29 200 -13 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 0 203 -32 0 203 -31 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 209 -40 0 210 -37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 208 -25 19 209 -23 minecraft:andesite
execute if score #zs room matches 4 run fill 19 210 -26 19 210 -22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 202 -30 19 204 -28 minecraft:andesite
execute if score #zs room matches 4 run fill 19 209 -32 19 210 -31 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 14 201 -40 15 202 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 2 208 -40 4 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 1 209 -40 3 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 7 203 -40 9 203 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 13 209 -40 13 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 13 209 -40 13 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 206 -17 0 208 -12 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 202 -14 0 203 -12 minecraft:andesite
execute if score #zs room matches 4 run fill 0 210 -8 0 210 -5 minecraft:andesite
execute if score #zs room matches 4 run fill 0 209 -11 0 210 -9 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 201 -1 1 201 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 13 206 -1 17 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 208 -5 39 210 -5 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 210 -13 39 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 -6 39 210 -3 minecraft:granite
execute if score #zs room matches 4 run fill 39 207 -4 39 208 -3 minecraft:andesite
execute if score #zs room matches 4 run fill 22 209 -20 27 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 28 209 -20 30 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 22 204 -20 27 205 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 31 206 -20 36 208 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 22 204 -1 24 206 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 29 210 -1 31 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 26 203 -1 29 205 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -1 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -20 19 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 16 201 -34 18 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -33 15 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -20 7 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -19 2 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -19 8 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -18 9 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -17 4 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -17 7 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -17 10 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -15 6 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -15 17 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -14 5 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -14 19 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -13 15 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -13 19 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -12 1 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -12 19 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -9 21 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -7 19 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -7 24 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -6 16 201 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -6 26 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -5 18 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -4 27 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -13 16 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 -13 16 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -12 18 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 -12 18 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -9 19 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 -9 19 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -5 24 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 20 202 -5 24 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -4 19 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 -4 19 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -4 25 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 25 202 -4 25 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -14 1 206 -13 minecraft:andesite
execute if score #zs room matches 5 run fill 1 207 -14 1 207 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -3 36 206 -2 minecraft:andesite
execute if score #zs room matches 5 run fill 31 207 -3 36 207 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -18 1 206 -15 minecraft:stone
execute if score #zs room matches 5 run fill 1 207 -18 1 207 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -17 6 206 -16 minecraft:stone
execute if score #zs room matches 5 run fill 5 207 -17 6 207 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 10 186 -28 19 199 -20 minecraft:stone
execute if score #zs room matches 6 run fill 11 186 -27 18 186 -21 minecraft:dirt
execute if score #zs room matches 6 run fill 11 187 -27 18 188 -21 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill 11 189 -27 18 201 -21 minecraft:air
execute if score #zs room matches 7 positioned 28 201 -10 run function rlk:room/prop/p_boulder
execute if score #zs room matches 7 positioned 7 201 -34 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 7 positioned 7 201 -31 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 7 positioned 12 201 -33 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 7 positioned 31 201 -7 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 7 positioned 3 201 -33 run function rlk:room/prop/p_lantern
execute if score #zs room matches 7 positioned 26 201 -19 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 7 positioned 13 201 -18 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 7 positioned 6 201 -23 run function rlk:room/prop/p_hay
execute if score #zs room matches 7 positioned 17 201 -23 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 26 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 35 201 -7 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 12 201 -23 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 24 201 -19 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 37 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 6 201 -35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 32 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 3 202 -16 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 27 202 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 9 201 -24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 13 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 11 201 -22 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 6 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 7 202 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 21 201 -10 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 4 201 -32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 4 201 -21 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 17 202 -32 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 5 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 27 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 6 201 -8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 15 202 -13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 24 201 -10 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 30 201 -5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 run setblock 1 208 -18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 1 208 -16 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 1 208 -13 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 5 208 -17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 5 208 -16 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 6 208 -16 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 32 208 -3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 32 208 -2 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 33 208 -3 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 34 208 -2 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 35 208 -3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 35 208 -2 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 36 208 -3 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 36 208 -2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned 32 201 -14 run function rlk:room/prop/p_oak
execute if score #zs room matches 8 positioned 34 201 -16 run function rlk:room/prop/p_oak
execute if score #zs room matches 8 positioned 12 201 -37 run function rlk:room/prop/p_oak
return 8
