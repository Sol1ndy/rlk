# 구역 건설 (normal9_6, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 39 -21 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 20 -21 208 38 minecraft:air
execute if score #zs room matches 2 run fill -39 209 20 -21 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 20 -2 209 20 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 39 -2 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 21 -2 208 38 minecraft:air
execute if score #zs room matches 4 run fill -20 209 21 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -29 200 27 -26 200 28 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -23 200 9 -22 200 12 minecraft:moss_block
execute if score #zs room matches 4 run fill -33 200 22 -32 200 25 minecraft:moss_block
execute if score #zs room matches 4 run fill -7 200 32 -6 200 33 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -25 200 5 -24 200 6 minecraft:gravel
execute if score #zs room matches 4 run fill -38 200 4 -34 200 5 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -40 205 13 -40 205 14 minecraft:tuff
execute if score #zs room matches 4 run fill -40 201 14 -40 201 17 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 210 11 -21 210 13 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -23 206 0 -23 208 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -29 207 0 -25 209 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -36 209 0 -36 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -29 209 0 -24 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -37 202 0 -37 202 0 minecraft:andesite
execute if score #zs room matches 4 run fill -40 201 24 -40 202 29 minecraft:granite
execute if score #zs room matches 4 run fill -40 201 25 -40 202 27 minecraft:andesite
execute if score #zs room matches 4 run fill -40 209 33 -40 209 35 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 209 26 -40 210 28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 206 22 -40 206 22 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 209 30 -40 210 31 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -37 208 39 -33 210 39 minecraft:andesite
execute if score #zs room matches 4 run fill -1 201 30 -1 202 35 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 201 24 -1 203 24 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -1 210 32 -1 210 33 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -1 204 34 -1 204 36 minecraft:andesite
execute if score #zs room matches 4 run fill -1 209 27 -1 210 29 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 202 23 -1 205 28 minecraft:cobblestone
execute if score #zs room matches 4 run fill -17 209 20 -17 209 20 minecraft:tuff
execute if score #zs room matches 4 run fill -18 210 20 -16 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -18 201 20 -15 201 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 209 20 -16 209 20 minecraft:granite
execute if score #zs room matches 4 run fill -8 201 39 -4 203 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -12 207 39 -8 209 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 4 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 39 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 20 -21 210 38 minecraft:air
execute if score #zs room matches 4 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 20 -2 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 21 -2 210 38 minecraft:air
execute if score #zs room matches 4 run fill -32 201 7 -32 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 8 -33 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 8 -30 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 9 -34 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 9 -29 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 10 -35 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 10 -29 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 11 -36 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 11 -28 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 12 -30 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 16 -23 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 17 -26 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 17 -22 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 18 -27 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 19 -28 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 20 -29 201 20 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 21 -30 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 21 -18 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 21 -3 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 22 -31 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 22 -17 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 22 -10 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 22 -2 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 24 -7 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 25 -26 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 25 -19 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 26 -25 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 26 -21 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 26 -11 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 27 -9 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 27 -7 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 28 -13 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 29 -22 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 29 -8 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 30 -23 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 30 -9 201 32 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 34 -14 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 35 -26 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 35 -10 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 36 -11 201 36 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 9 -31 201 11 minecraft:dirt
execute if score #zs room matches 4 run fill -33 202 9 -31 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 10 -34 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 10 -34 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 10 -30 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill -30 202 10 -30 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 18 -22 201 19 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 18 -22 202 19 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 19 -27 201 20 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 19 -27 202 20 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 20 -28 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 20 -28 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 20 -21 201 20 minecraft:dirt
execute if score #zs room matches 5 run fill -21 202 20 -21 202 20 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 21 -29 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 21 -29 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 21 -19 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -20 202 21 -19 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 25 -25 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 25 -25 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 25 -21 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill -21 202 25 -21 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 26 -24 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 26 -24 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 26 -22 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 26 -22 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 27 -23 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -23 202 27 -23 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 28 -11 201 34 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 28 -11 202 34 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 30 -10 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 30 -10 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 34 -13 201 34 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 34 -13 202 34 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 20 -22 202 21 minecraft:dirt
execute if score #zs room matches 5 run fill -26 203 20 -22 203 21 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 21 -27 202 22 minecraft:dirt
execute if score #zs room matches 5 run fill -27 203 21 -27 203 22 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 21 -21 202 24 minecraft:dirt
execute if score #zs room matches 5 run fill -21 203 21 -21 203 24 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 22 -22 202 25 minecraft:dirt
execute if score #zs room matches 5 run fill -24 203 22 -22 203 25 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 24 -25 202 24 minecraft:dirt
execute if score #zs room matches 5 run fill -25 203 24 -25 203 24 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 26 -23 202 26 minecraft:dirt
execute if score #zs room matches 5 run fill -23 203 26 -23 203 26 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 7 -35 205 7 minecraft:andesite
execute if score #zs room matches 5 run fill -36 206 7 -35 206 7 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 36 -22 205 38 minecraft:andesite
execute if score #zs room matches 5 run fill -22 206 36 -22 206 38 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 8 -35 205 8 minecraft:stone
execute if score #zs room matches 5 run fill -36 206 8 -35 206 8 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 36 -19 205 38 minecraft:stone
execute if score #zs room matches 5 run fill -21 206 36 -19 206 38 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 38 -16 206 38 minecraft:andesite
execute if score #zs room matches 5 run fill -16 207 38 -16 207 38 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 33 -9 206 35 minecraft:stone
execute if score #zs room matches 5 run fill -9 207 33 -9 207 35 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 34 -10 206 34 minecraft:stone
execute if score #zs room matches 5 run fill -10 207 34 -10 207 34 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 34 -8 206 34 minecraft:stone
execute if score #zs room matches 5 run fill -8 207 34 -8 207 34 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 36 -13 206 37 minecraft:stone
execute if score #zs room matches 5 run fill -16 207 36 -13 207 37 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 38 -13 206 38 minecraft:stone
execute if score #zs room matches 5 run fill -15 207 38 -13 207 38 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 28 -36 207 29 minecraft:andesite
execute if score #zs room matches 5 run fill -36 208 28 -36 208 29 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 22 -25 207 23 minecraft:stone
execute if score #zs room matches 5 run fill -26 208 22 -25 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 23 -27 207 24 minecraft:stone
execute if score #zs room matches 5 run fill -27 208 23 -27 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 24 -26 207 24 minecraft:stone
execute if score #zs room matches 5 run fill -26 208 24 -26 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 28 -37 207 29 minecraft:stone
execute if score #zs room matches 5 run fill -37 208 28 -37 208 29 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 28 -9 207 29 minecraft:stone
execute if score #zs room matches 5 run fill -10 208 28 -9 208 29 minecraft:podzol
execute if score #zs room matches 5 positioned -25 202 29 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned -20 201 32 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned -35 201 23 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 5 positioned -35 201 33 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 5 positioned -20 201 28 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 5 positioned -33 201 15 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 5 positioned -5 202 21 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned -14 201 24 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 5 positioned -24 201 33 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 5 positioned -39 201 38 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 5 positioned -23 201 13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -33 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -14 201 33 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -2 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -9 202 21 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -14 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -22 201 8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -14 201 23 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -24 201 31 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -15 201 31 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -9 201 38 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -7 202 24 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -24 201 32 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -4 201 35 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -14 201 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -18 201 37 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -9 202 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -18 201 30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -30 203 10 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -22 201 7 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -28 201 4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -35 201 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -24 203 28 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -23 204 20 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 run setblock -37 209 28 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -37 209 29 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -36 207 7 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -36 207 8 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -36 209 28 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -35 207 8 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -27 209 23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -27 209 24 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -26 209 22 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -26 209 23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -26 209 24 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -25 209 23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -22 207 36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -22 207 37 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -22 207 38 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -21 207 36 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -21 207 38 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -20 207 38 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -19 207 37 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -16 208 37 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -16 208 38 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -15 208 36 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -15 208 37 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -15 208 38 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -14 208 36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -14 208 37 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -14 208 38 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -13 208 36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -13 208 38 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -10 209 28 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -10 209 29 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -9 209 28 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -9 209 29 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -9 208 34 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -9 208 35 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned -37 201 21 run function rlk:room/prop/p_oak
execute if score #zs room matches 6 positioned -24 201 8 run function rlk:room/prop/p_birch
return 6
