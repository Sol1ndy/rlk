# 구역 건설 (normal9_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -40 38 208 -21 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -40 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 21 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 33 200 -5 37 200 -4 minecraft:gravel
execute if score #zs room matches 4 run fill 31 200 -55 33 200 -54 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 30 200 -54 31 200 -51 minecraft:moss_block
execute if score #zs room matches 4 run fill 23 200 -16 27 200 -15 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 37 200 -45 38 200 -42 minecraft:moss_block
execute if score #zs room matches 4 run fill 32 200 -3 34 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 31 200 -34 35 200 -33 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 28 200 -39 29 200 -38 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 34 200 -40 37 200 -37 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 21 200 -41 22 200 -38 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 20 204 -57 20 205 -56 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 206 -58 20 206 -55 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 210 -53 20 210 -49 minecraft:andesite
execute if score #zs room matches 4 run fill 20 210 -42 20 210 -42 minecraft:andesite
execute if score #zs room matches 4 run fill 39 210 -57 39 210 -56 minecraft:andesite
execute if score #zs room matches 4 run fill 39 209 -57 39 210 -56 minecraft:andesite
execute if score #zs room matches 4 run fill 39 210 -41 39 210 -41 minecraft:andesite
execute if score #zs room matches 4 run fill 39 207 -57 39 208 -55 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 30 210 -60 33 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 35 202 -60 37 203 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 29 206 -60 32 207 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 30 209 -60 30 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 207 -38 20 210 -36 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 209 -27 20 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 201 -36 20 202 -31 minecraft:tuff
execute if score #zs room matches 4 run fill 39 207 -38 39 210 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 39 210 -21 39 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 207 -6 20 208 -4 minecraft:andesite
execute if score #zs room matches 4 run fill 20 209 -6 20 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 209 -11 20 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 207 -18 20 210 -15 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 39 204 -9 39 206 -7 minecraft:tuff
execute if score #zs room matches 4 run fill 39 209 -17 39 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 202 -20 39 203 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 39 206 -20 39 209 -17 minecraft:granite
execute if score #zs room matches 4 run fill 22 207 -1 27 209 -1 minecraft:granite
execute if score #zs room matches 4 run fill 29 210 -1 34 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 29 210 -1 33 210 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 29 204 -1 33 205 -1 minecraft:granite
execute if score #zs room matches 4 run fill 25 209 -1 27 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 38 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 28 201 -46 29 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -45 27 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -44 26 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -28 25 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -28 35 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -26 24 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -26 36 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -25 34 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -22 26 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 -22 34 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -22 38 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -21 38 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -20 28 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -20 32 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -19 31 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -18 28 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -16 37 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -24 34 201 -23 minecraft:dirt
execute if score #zs room matches 4 run fill 26 202 -24 34 202 -23 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -22 33 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 -22 33 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -21 37 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 -21 37 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -20 31 201 -20 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 -20 31 202 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -20 33 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -20 33 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -48 22 205 -47 minecraft:andesite
execute if score #zs room matches 5 run fill 21 206 -48 22 206 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -54 25 205 -52 minecraft:stone
execute if score #zs room matches 5 run fill 25 206 -54 25 206 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -53 24 205 -53 minecraft:stone
execute if score #zs room matches 5 run fill 24 206 -53 24 206 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -53 26 205 -53 minecraft:stone
execute if score #zs room matches 5 run fill 26 206 -53 26 206 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -52 22 205 -49 minecraft:stone
execute if score #zs room matches 5 run fill 21 206 -52 22 206 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -29 23 206 -29 minecraft:andesite
execute if score #zs room matches 5 run fill 23 207 -29 23 207 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -10 28 206 -10 minecraft:andesite
execute if score #zs room matches 5 run fill 27 207 -10 28 207 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -29 24 206 -28 minecraft:stone
execute if score #zs room matches 5 run fill 24 207 -29 24 207 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -28 23 206 -28 minecraft:stone
execute if score #zs room matches 5 run fill 23 207 -28 23 207 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -11 28 206 -11 minecraft:stone
execute if score #zs room matches 5 run fill 27 207 -11 28 207 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 31 186 -60 37 199 -54 minecraft:stone
execute if score #zs room matches 5 run fill 31 186 -53 37 199 -46 minecraft:stone
execute if score #zs room matches 6 run fill 31 186 -44 37 199 -40 minecraft:stone
execute if score #zs room matches 6 run fill 20 186 -39 26 199 -35 minecraft:stone
execute if score #zs room matches 7 run fill 28 186 -39 39 199 -35 minecraft:stone
execute if score #zs room matches 8 run fill 32 186 -59 36 186 -55 minecraft:dirt
execute if score #zs room matches 8 run fill 32 187 -59 36 188 -55 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 32 189 -59 36 201 -55 minecraft:air
execute if score #zs room matches 8 run fill 32 186 -52 36 186 -47 minecraft:dirt
execute if score #zs room matches 8 run fill 32 187 -52 36 188 -47 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 32 189 -52 36 201 -47 minecraft:air
execute if score #zs room matches 8 run fill 32 186 -43 36 186 -41 minecraft:dirt
execute if score #zs room matches 8 run fill 32 187 -43 36 188 -41 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 32 189 -43 36 201 -41 minecraft:air
execute if score #zs room matches 9 run fill 21 186 -38 25 186 -36 minecraft:dirt
execute if score #zs room matches 9 run fill 21 187 -38 25 188 -36 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill 21 189 -38 25 201 -36 minecraft:air
execute if score #zs room matches 9 run fill 29 186 -38 38 186 -36 minecraft:dirt
execute if score #zs room matches 9 run fill 29 187 -38 38 188 -36 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill 29 189 -38 38 201 -36 minecraft:air
execute if score #zs room matches 9 positioned 35 201 -13 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 9 positioned 31 203 -21 run function rlk:room/prop/p_lantern
execute if score #zs room matches 9 positioned 28 201 -56 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 9 positioned 23 201 -44 run function rlk:room/prop/p_boulder
execute if score #zs room matches 9 positioned 21 201 -32 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 9 positioned 33 201 -8 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 9 positioned 25 201 -33 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 9 positioned 37 201 -5 run function rlk:room/prop/p_crates
execute if score #zs room matches 9 positioned 34 203 -21 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 9 positioned 21 201 -57 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 9 positioned 25 201 -46 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 9 positioned 21 201 -20 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 9 positioned 28 201 -34 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 23 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 22 201 -7 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 28 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 37 201 -53 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 25 201 -4 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned 28 201 -29 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned 22 201 -54 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 24 201 -20 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 38 201 -54 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 22 201 -14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 29 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 34 201 -55 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 34 203 -24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 38 202 -19 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 25 201 -34 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 38 201 -49 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 27 201 -59 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 28 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 34 201 -5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 run setblock 21 207 -50 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 21 207 -49 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 21 207 -48 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 22 207 -51 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 22 207 -50 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 22 207 -49 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 22 207 -47 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 23 208 -29 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 23 208 -28 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 24 207 -53 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 25 207 -54 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 25 207 -52 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 27 208 -10 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 28 208 -11 minecraft:azalea_leaves[persistent=true] keep
return 10
