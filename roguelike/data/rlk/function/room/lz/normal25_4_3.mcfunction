# 구역 건설 (normal25_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 2 run fill 21 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 33 200 -48 34 200 -46 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 30 200 -45 31 200 -42 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 34 200 -57 35 200 -54 minecraft:gravel
execute if score #zs room matches 3 run fill 20 205 -54 20 207 -51 minecraft:moss_block
execute if score #zs room matches 3 run fill 20 209 -60 20 210 -56 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 20 209 -54 20 210 -50 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 39 206 -60 39 208 -55 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 39 209 -46 39 209 -44 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 39 206 -50 39 209 -49 minecraft:andesite
execute if score #zs room matches 3 run fill 39 210 -50 39 210 -48 minecraft:moss_block
execute if score #zs room matches 3 run fill 39 204 -53 39 206 -52 minecraft:cobblestone
execute if score #zs room matches 3 run fill 29 210 -60 29 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 34 209 -60 37 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 32 210 -60 34 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 32 207 -60 36 209 -60 minecraft:moss_block
execute if score #zs room matches 3 run fill 20 203 -37 20 206 -35 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 208 -23 20 209 -22 minecraft:moss_block
execute if score #zs room matches 3 run fill 20 210 -24 20 210 -24 minecraft:andesite
execute if score #zs room matches 3 run fill 20 209 -30 20 210 -29 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 202 -35 20 202 -32 minecraft:tuff
execute if score #zs room matches 3 run fill 39 209 -40 39 210 -35 minecraft:tuff
execute if score #zs room matches 3 run fill 39 205 -36 39 207 -32 minecraft:moss_block
execute if score #zs room matches 3 run fill 39 206 -32 39 208 -31 minecraft:cobblestone
execute if score #zs room matches 3 run fill 39 210 -29 39 210 -25 minecraft:moss_block
execute if score #zs room matches 3 run fill 39 203 -32 39 203 -27 minecraft:granite
execute if score #zs room matches 3 run fill 39 209 -37 39 210 -35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 37 201 -21 37 203 -21 minecraft:cobblestone
execute if score #zs room matches 3 run fill 24 202 -21 27 205 -21 minecraft:andesite
execute if score #zs room matches 3 run fill 34 209 -21 34 210 -21 minecraft:cobblestone
execute if score #zs room matches 3 run fill 21 209 -21 22 210 -21 minecraft:granite
execute if score #zs room matches 3 run fill 28 205 -21 30 205 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 29 201 -21 30 203 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 3 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 3 run fill 21 201 -48 25 201 -48 minecraft:podzol
execute if score #zs room matches 3 run fill 26 201 -47 26 201 -47 minecraft:podzol
execute if score #zs room matches 3 run fill 27 201 -46 27 201 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 26 201 -45 26 201 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 25 201 -44 25 201 -40 minecraft:podzol
execute if score #zs room matches 3 run fill 21 201 -40 24 201 -40 minecraft:podzol
execute if score #zs room matches 3 run fill 26 201 -35 31 201 -35 minecraft:podzol
execute if score #zs room matches 3 run fill 26 201 -34 26 201 -29 minecraft:podzol
execute if score #zs room matches 3 run fill 31 201 -34 31 201 -28 minecraft:podzol
execute if score #zs room matches 3 run fill 27 201 -29 28 201 -28 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -29 30 201 -28 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -28 29 201 -28 minecraft:podzol
execute if score #zs room matches 3 run fill 34 201 -27 38 201 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 36 201 -26 36 201 -23 minecraft:podzol
execute if score #zs room matches 3 run fill 37 201 -23 38 201 -23 minecraft:podzol
execute if score #zs room matches 3 run fill 21 201 -47 25 201 -47 minecraft:dirt
execute if score #zs room matches 3 run fill 21 202 -47 25 202 -47 minecraft:podzol
execute if score #zs room matches 3 run fill 21 201 -46 21 201 -46 minecraft:dirt
execute if score #zs room matches 3 run fill 21 202 -46 21 202 -46 minecraft:podzol
execute if score #zs room matches 3 run fill 25 201 -46 26 201 -46 minecraft:dirt
execute if score #zs room matches 3 run fill 25 202 -46 26 202 -46 minecraft:podzol
execute if score #zs room matches 3 run fill 25 201 -45 25 201 -45 minecraft:dirt
execute if score #zs room matches 3 run fill 25 202 -45 25 202 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 24 201 -44 24 201 -41 minecraft:dirt
execute if score #zs room matches 3 run fill 24 202 -44 24 202 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 22 201 -41 23 201 -41 minecraft:dirt
execute if score #zs room matches 3 run fill 22 202 -41 23 202 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 27 201 -34 30 201 -33 minecraft:dirt
execute if score #zs room matches 3 run fill 27 202 -34 30 202 -33 minecraft:podzol
execute if score #zs room matches 3 run fill 27 201 -32 28 201 -30 minecraft:dirt
execute if score #zs room matches 3 run fill 27 202 -32 28 202 -30 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -30 30 201 -30 minecraft:dirt
execute if score #zs room matches 3 run fill 29 202 -30 30 202 -30 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -29 29 201 -29 minecraft:dirt
execute if score #zs room matches 3 run fill 29 202 -29 29 202 -29 minecraft:podzol
execute if score #zs room matches 3 run fill 37 201 -26 38 201 -26 minecraft:dirt
execute if score #zs room matches 3 run fill 37 202 -26 38 202 -26 minecraft:podzol
execute if score #zs room matches 3 run fill 37 201 -25 37 201 -24 minecraft:dirt
execute if score #zs room matches 3 run fill 37 202 -25 37 202 -24 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 -24 38 201 -24 minecraft:dirt
execute if score #zs room matches 3 run fill 38 202 -24 38 202 -24 minecraft:podzol
execute if score #zs room matches 3 run fill 22 201 -46 24 202 -45 minecraft:dirt
execute if score #zs room matches 3 run fill 22 203 -46 24 203 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 22 201 -44 23 202 -42 minecraft:dirt
execute if score #zs room matches 4 run fill 22 203 -44 23 203 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -25 38 202 -25 minecraft:dirt
execute if score #zs room matches 4 run fill 38 203 -25 38 203 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -46 29 206 -46 minecraft:andesite
execute if score #zs room matches 4 run fill 29 207 -46 29 207 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -48 31 206 -47 minecraft:stone
execute if score #zs room matches 4 run fill 30 207 -48 31 207 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -47 29 206 -47 minecraft:stone
execute if score #zs room matches 4 run fill 29 207 -47 29 207 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -46 30 206 -46 minecraft:stone
execute if score #zs room matches 4 run fill 30 207 -46 30 207 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -45 21 207 -45 minecraft:andesite
execute if score #zs room matches 4 run fill 21 208 -45 21 208 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -32 29 207 -31 minecraft:andesite
execute if score #zs room matches 4 run fill 29 208 -32 29 208 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -44 21 207 -41 minecraft:stone
execute if score #zs room matches 4 run fill 21 208 -44 21 208 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -32 30 207 -31 minecraft:stone
execute if score #zs room matches 4 run fill 30 208 -32 30 208 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 20 186 -58 25 199 -53 minecraft:stone
execute if score #zs room matches 4 run fill 27 186 -58 39 199 -53 minecraft:stone
execute if score #zs room matches 5 run fill 27 186 -54 32 199 -51 minecraft:stone
execute if score #zs room matches 5 run fill 21 186 -57 24 186 -54 minecraft:dirt
execute if score #zs room matches 5 run fill 21 187 -57 24 188 -54 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 21 189 -57 24 201 -54 minecraft:air
execute if score #zs room matches 5 run fill 28 186 -57 38 186 -54 minecraft:dirt
execute if score #zs room matches 6 run fill 28 187 -57 38 188 -54 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill 28 189 -57 38 201 -54 minecraft:air
execute if score #zs room matches 6 run fill 28 186 -53 31 186 -52 minecraft:dirt
execute if score #zs room matches 6 run fill 28 187 -53 31 188 -52 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill 28 189 -53 31 201 -52 minecraft:air
execute if score #zs room matches 6 positioned 30 202 -28 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 6 positioned 24 201 -33 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 6 positioned 35 201 -49 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 6 positioned 36 201 -32 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 6 positioned 37 201 -46 run function rlk:room/prop/p_boulder
execute if score #zs room matches 6 positioned 35 201 -42 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 6 positioned 30 202 -35 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 6 positioned 24 201 -49 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 6 positioned 24 201 -39 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 6 positioned 38 201 -36 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 6 positioned 29 203 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 26 201 -36 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned 34 201 -38 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 29 203 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 32 201 -33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 28 201 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 23 201 -31 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 36 201 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 35 201 -24 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned 33 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 29 201 -39 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned 29 201 -54 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned 25 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 24 201 -35 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 run setblock 21 209 -45 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 21 209 -43 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 29 208 -46 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 29 209 -32 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 30 208 -48 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 30 208 -46 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 30 209 -31 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 31 208 -48 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 31 208 -47 minecraft:short_grass keep
return 7
