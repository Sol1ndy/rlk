# 구역 건설 (normal6_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 19 minecraft:air
execute if score #zs room matches 1 run fill -19 209 1 -1 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 39 -1 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 20 -1 208 38 minecraft:air
execute if score #zs room matches 2 run fill -19 209 20 -1 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 1 18 208 19 minecraft:air
execute if score #zs room matches 3 run fill 0 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 20 18 208 38 minecraft:air
execute if score #zs room matches 4 run fill 0 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 6 200 15 7 200 16 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 4 200 21 7 200 22 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -17 200 28 -16 200 29 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -16 200 22 -15 200 25 minecraft:moss_block
execute if score #zs room matches 5 run fill 11 200 19 12 200 20 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 202 4 -20 204 9 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 209 17 -20 210 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 209 8 -20 210 8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 206 10 -20 206 13 minecraft:andesite
execute if score #zs room matches 5 run fill -20 205 0 -20 208 0 minecraft:andesite
execute if score #zs room matches 5 run fill -2 208 0 -1 208 0 minecraft:tuff
execute if score #zs room matches 5 run fill -10 207 0 -6 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -17 210 0 -12 210 0 minecraft:andesite
execute if score #zs room matches 5 run fill -20 210 38 -20 210 38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 210 27 -20 210 27 minecraft:andesite
execute if score #zs room matches 5 run fill -20 209 32 -20 210 33 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 210 29 -20 210 32 minecraft:andesite
execute if score #zs room matches 5 run fill -20 206 38 -20 208 38 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -19 202 39 -17 203 39 minecraft:tuff
execute if score #zs room matches 5 run fill -20 210 39 -18 210 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -13 209 39 -8 210 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill -9 201 39 -5 201 39 minecraft:tuff
execute if score #zs room matches 5 run fill 19 210 19 19 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 207 6 19 210 7 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 19 210 1 19 210 3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 203 5 19 203 5 minecraft:andesite
execute if score #zs room matches 5 run fill 19 202 12 19 204 17 minecraft:tuff
execute if score #zs room matches 5 run fill 4 210 0 9 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 3 203 0 8 206 0 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 7 203 0 8 206 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 208 0 1 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 206 34 19 207 38 minecraft:granite
execute if score #zs room matches 5 run fill 19 206 30 19 209 34 minecraft:andesite
execute if score #zs room matches 5 run fill 19 209 35 19 210 38 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 210 33 19 210 35 minecraft:moss_block
execute if score #zs room matches 5 run fill 1 206 39 3 208 39 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 13 209 39 17 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 207 39 10 210 39 minecraft:andesite
execute if score #zs room matches 5 run fill 7 204 39 12 204 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 207 39 19 210 39 minecraft:andesite
execute if score #zs room matches 5 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 1 -1 210 19 minecraft:air
execute if score #zs room matches 5 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 39 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 20 -1 210 38 minecraft:air
execute if score #zs room matches 5 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 1 18 210 19 minecraft:air
execute if score #zs room matches 5 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 20 18 210 38 minecraft:air
execute if score #zs room matches 5 run fill 0 201 9 3 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 10 0 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 10 4 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 11 4 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 14 -1 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 14 3 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 15 -6 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 15 2 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 16 -5 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 22 -7 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 23 -12 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 24 6 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 25 -11 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 25 -1 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 25 5 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 25 8 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 26 -10 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 26 -2 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 26 4 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 26 8 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 27 -9 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 27 -5 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 27 3 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 28 -3 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 28 2 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 29 -4 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 29 1 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 31 7 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 10 2 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 10 2 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 11 3 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 11 3 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 14 0 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill 0 202 14 0 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 15 -5 201 15 minecraft:dirt
execute if score #zs room matches 5 run fill -5 202 15 -5 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 22 -6 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill -6 202 22 -6 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 23 -7 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 23 -7 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 25 -7 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 25 -7 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 25 -5 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill -5 202 25 -5 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 26 -7 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 26 -7 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 26 7 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 26 7 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 27 -8 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 27 -8 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 27 4 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 27 4 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 28 -9 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 28 -9 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 28 -5 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -5 202 28 -5 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 28 3 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 28 3 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 7 4 205 8 minecraft:stone
execute if score #zs room matches 5 run fill 3 206 7 4 206 8 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 8 -9 206 8 minecraft:andesite
execute if score #zs room matches 5 run fill -11 207 8 -9 207 8 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 9 -10 206 9 minecraft:andesite
execute if score #zs room matches 6 run fill -11 207 9 -10 207 9 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 7 -9 206 7 minecraft:stone
execute if score #zs room matches 6 run fill -10 207 7 -9 207 7 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 1 6 207 1 minecraft:andesite
execute if score #zs room matches 6 run fill 6 208 1 6 208 1 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 2 2 207 2 minecraft:andesite
execute if score #zs room matches 6 run fill 2 208 2 2 208 2 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 9 12 207 10 minecraft:andesite
execute if score #zs room matches 6 run fill 12 208 9 12 208 10 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 28 -6 207 28 minecraft:andesite
execute if score #zs room matches 6 run fill -6 208 28 -6 208 28 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 1 5 207 1 minecraft:stone
execute if score #zs room matches 6 run fill 2 208 1 5 208 1 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 2 6 207 2 minecraft:stone
execute if score #zs room matches 6 run fill 3 208 2 6 208 2 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 9 11 207 10 minecraft:stone
execute if score #zs room matches 6 run fill 11 208 9 11 208 10 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 27 -6 207 27 minecraft:stone
execute if score #zs room matches 6 run fill -7 208 27 -6 208 27 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 28 -7 207 28 minecraft:stone
execute if score #zs room matches 6 run fill -7 208 28 -7 208 28 minecraft:podzol
execute if score #zs room matches 6 run fill -15 186 14 -8 199 20 minecraft:stone
execute if score #zs room matches 6 run fill -20 186 31 -11 199 36 minecraft:stone
execute if score #zs room matches 7 run fill -9 186 31 0 199 36 minecraft:stone
execute if score #zs room matches 8 run fill -14 186 15 -9 186 19 minecraft:dirt
execute if score #zs room matches 8 run fill -14 187 15 -9 188 19 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -14 189 15 -9 201 19 minecraft:air
execute if score #zs room matches 8 run fill -19 186 32 -12 186 35 minecraft:dirt
execute if score #zs room matches 8 run fill -19 187 32 -12 188 35 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -19 189 32 -12 201 35 minecraft:air
execute if score #zs room matches 9 run fill -8 186 32 -1 186 35 minecraft:dirt
execute if score #zs room matches 9 run fill -8 187 32 -1 188 35 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -8 189 32 -1 201 35 minecraft:air
execute if score #zs room matches 9 positioned 17 201 18 run function rlk:room/prop/p_hay
execute if score #zs room matches 9 positioned 10 201 6 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 9 positioned 7 201 20 run function rlk:room/prop/p_boulder
execute if score #zs room matches 9 positioned 3 203 29 run function rlk:room/prop/p_hay
execute if score #zs room matches 9 positioned -9 201 11 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 9 positioned 0 201 27 run function rlk:room/prop/p_hay
execute if score #zs room matches 9 positioned 4 202 13 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 9 positioned -17 201 11 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 9 positioned -2 201 8 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 9 positioned -9 201 31 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 9 positioned 4 201 34 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 9 positioned 14 201 3 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 9 positioned 0 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -19 201 17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 11 201 12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -1 201 38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -8 201 11 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned -19 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 2 201 24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -6 201 8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned 0 201 18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -12 202 25 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 13 201 28 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -8 201 34 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 0 201 20 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -19 201 30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 11 201 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -3 202 15 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 7 201 2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 12 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -13 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 18 201 15 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned 7 201 37 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -16 201 22 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned -13 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -19 201 22 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 1 201 21 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -15 201 14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 4 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 2 202 28 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -13 201 27 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -3 201 5 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned 9 201 8 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 run setblock -10 208 7 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -10 208 8 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -10 208 9 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -9 208 8 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -7 209 28 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -6 209 27 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 2 209 1 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 2 209 2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 3 209 2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 3 207 8 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 4 207 8 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 5 209 2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 6 209 2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 11 209 9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 11 209 10 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 12 209 9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 12 209 10 minecraft:short_grass keep
execute if score #zs room matches 10 positioned -6 201 7 run function rlk:room/prop/p_oak
execute if score #zs room matches 10 positioned -2 201 4 run function rlk:room/prop/p_oak
execute if score #zs room matches 10 positioned 7 201 14 run function rlk:room/prop/p_birch
execute if score #zs room matches 10 positioned -15 201 12 run function rlk:room/prop/p_oak
return 10
