# 구역 건설 (normal7_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 19 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 39 -41 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 20 -41 208 38 minecraft:air
execute if score #zs room matches 2 run fill -59 209 20 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 3 run fill -40 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -40 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -42 200 20 -40 200 21 minecraft:gravel
execute if score #zs room matches 5 run fill -52 200 19 -51 200 20 minecraft:gravel
execute if score #zs room matches 5 run fill -51 200 34 -47 200 37 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -55 200 14 -53 200 16 minecraft:moss_block
execute if score #zs room matches 5 run fill -50 200 9 -49 200 11 minecraft:gravel
execute if score #zs room matches 5 run fill -31 200 32 -29 200 35 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -43 200 14 -41 200 17 minecraft:gravel
execute if score #zs room matches 5 run fill -60 208 5 -60 209 9 minecraft:tuff
execute if score #zs room matches 5 run fill -60 209 7 -60 210 12 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -60 209 10 -60 210 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 16 -60 210 17 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -60 201 17 -60 202 17 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 202 9 -60 203 14 minecraft:granite
execute if score #zs room matches 5 run fill -54 210 0 -52 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 0 -60 210 0 minecraft:granite
execute if score #zs room matches 5 run fill -60 206 0 -58 208 0 minecraft:tuff
execute if score #zs room matches 5 run fill -43 210 0 -41 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 32 -60 210 34 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 204 28 -60 204 28 minecraft:andesite
execute if score #zs room matches 5 run fill -60 210 39 -60 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 208 36 -60 210 38 minecraft:andesite
execute if score #zs room matches 5 run fill -51 202 39 -47 203 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -56 206 39 -55 207 39 minecraft:andesite
execute if score #zs room matches 5 run fill -57 210 39 -55 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 201 39 -58 201 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill -49 210 39 -45 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 209 3 -21 210 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 206 0 -21 209 5 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -21 205 10 -21 206 12 minecraft:granite
execute if score #zs room matches 5 run fill -21 205 12 -21 206 13 minecraft:moss_block
execute if score #zs room matches 5 run fill -36 201 0 -35 201 0 minecraft:granite
execute if score #zs room matches 5 run fill -28 208 0 -26 210 0 minecraft:andesite
execute if score #zs room matches 5 run fill -39 207 0 -39 208 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 202 24 -21 203 29 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 201 31 -21 204 35 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -21 209 28 -21 209 28 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -37 204 39 -36 206 39 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -34 209 39 -31 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -36 210 39 -36 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -27 206 39 -25 207 39 minecraft:tuff
execute if score #zs room matches 5 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 1 -41 210 19 minecraft:air
execute if score #zs room matches 5 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 20 -41 210 38 minecraft:air
execute if score #zs room matches 5 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 5 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 5 run fill -52 201 1 -51 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 1 -23 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 2 -51 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 2 -29 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 2 -22 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 3 -30 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 3 -26 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 4 -50 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 4 -27 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 5 -53 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 6 -52 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 8 -31 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 11 -32 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 12 -33 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 15 -32 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 16 -35 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 16 -31 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 16 -23 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 17 -30 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 18 -24 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 19 -26 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 20 -45 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 21 -47 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 23 -48 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 24 -45 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 25 -36 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 25 -34 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 25 -32 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 26 -36 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 26 -33 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 27 -46 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 27 -38 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 28 -37 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 29 -44 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 29 -39 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 30 -41 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 31 -43 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 32 -49 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 1 -53 201 1 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 1 -53 202 1 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 2 -52 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill -53 202 2 -52 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 2 -26 201 2 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 2 -26 202 2 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 3 -27 201 3 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 3 -27 202 3 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 4 -54 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 4 -54 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 4 -28 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 4 -28 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 5 -52 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 5 -52 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 8 -30 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill -30 202 8 -30 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 11 -31 201 15 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 11 -31 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 12 -32 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 12 -32 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 16 -27 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 16 -27 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 18 -33 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 18 -33 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 19 -32 201 23 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 19 -32 202 23 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 23 -34 201 23 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 23 -34 202 23 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 24 -46 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill -46 202 24 -46 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 25 -45 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -45 202 25 -45 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 26 -38 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 26 -38 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 27 -39 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 27 -39 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 29 -41 201 29 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 29 -41 202 29 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 31 -50 201 31 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 31 -50 202 31 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 31 -51 201 31 minecraft:stone
execute if score #zs room matches 5 run fill -51 202 31 -51 202 31 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 31 -49 201 31 minecraft:stone
execute if score #zs room matches 5 run fill -49 202 31 -49 202 31 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 26 -52 202 29 minecraft:andesite
execute if score #zs room matches 5 run fill -52 203 26 -52 203 29 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 26 -48 202 27 minecraft:andesite
execute if score #zs room matches 5 run fill -48 203 26 -48 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 1 -55 202 3 minecraft:dirt
execute if score #zs room matches 6 run fill -59 203 1 -55 203 3 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 2 -54 202 3 minecraft:dirt
execute if score #zs room matches 6 run fill -54 203 2 -54 203 3 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 26 -49 202 30 minecraft:stone
execute if score #zs room matches 6 run fill -51 203 26 -49 203 30 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 28 -48 202 30 minecraft:stone
execute if score #zs room matches 6 run fill -48 203 28 -48 203 30 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 30 -52 202 30 minecraft:stone
execute if score #zs room matches 6 run fill -52 203 30 -52 203 30 minecraft:podzol
execute if score #zs room matches 6 run fill -50 201 14 -50 205 15 minecraft:andesite
execute if score #zs room matches 6 run fill -50 206 14 -50 206 15 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 15 -51 205 15 minecraft:andesite
execute if score #zs room matches 6 run fill -51 206 15 -51 206 15 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 15 -49 205 15 minecraft:andesite
execute if score #zs room matches 6 run fill -49 206 15 -49 206 15 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 17 -58 205 19 minecraft:andesite
execute if score #zs room matches 6 run fill -59 206 17 -58 206 19 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 22 -58 205 22 minecraft:andesite
execute if score #zs room matches 6 run fill -59 206 22 -58 206 22 minecraft:podzol
execute if score #zs room matches 6 run fill -50 201 16 -50 205 16 minecraft:stone
execute if score #zs room matches 6 run fill -50 206 16 -50 206 16 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 20 -58 205 21 minecraft:stone
execute if score #zs room matches 6 run fill -59 206 20 -58 206 21 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 24 -26 205 25 minecraft:stone
execute if score #zs room matches 6 run fill -27 206 24 -26 206 25 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 20 -22 206 23 minecraft:andesite
execute if score #zs room matches 6 run fill -22 207 20 -22 207 23 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 26 -56 206 27 minecraft:stone
execute if score #zs room matches 6 run fill -57 207 26 -56 207 27 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 24 -32 207 24 minecraft:andesite
execute if score #zs room matches 6 run fill -33 208 24 -32 208 24 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 25 -33 207 25 minecraft:andesite
execute if score #zs room matches 6 run fill -33 208 25 -33 208 25 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 22 -50 207 23 minecraft:stone
execute if score #zs room matches 6 run fill -51 208 22 -50 208 23 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 23 -33 207 23 minecraft:stone
execute if score #zs room matches 6 run fill -33 208 23 -33 208 23 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 24 -34 207 24 minecraft:stone
execute if score #zs room matches 6 run fill -34 208 24 -34 208 24 minecraft:podzol
execute if score #zs room matches 6 run fill -47 186 0 -40 199 7 minecraft:stone
execute if score #zs room matches 7 run fill -41 186 32 -36 199 37 minecraft:stone
execute if score #zs room matches 7 run fill -34 186 32 -30 199 37 minecraft:stone
execute if score #zs room matches 7 run fill -28 186 32 -21 199 37 minecraft:stone
execute if score #zs room matches 8 run fill -46 186 1 -41 186 6 minecraft:dirt
execute if score #zs room matches 8 run fill -46 187 1 -41 188 6 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -46 189 1 -41 201 6 minecraft:air
execute if score #zs room matches 8 run fill -40 186 33 -37 186 36 minecraft:dirt
execute if score #zs room matches 8 run fill -40 187 33 -37 188 36 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -40 189 33 -37 201 36 minecraft:air
execute if score #zs room matches 9 run fill -33 186 33 -31 186 36 minecraft:dirt
execute if score #zs room matches 9 run fill -33 187 33 -31 188 36 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -33 189 33 -31 201 36 minecraft:air
execute if score #zs room matches 9 run fill -27 186 33 -22 186 36 minecraft:dirt
execute if score #zs room matches 9 run fill -27 187 33 -22 188 36 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -27 189 33 -22 201 36 minecraft:air
execute if score #zs room matches 9 positioned -54 201 34 run function rlk:room/prop/p_hay
execute if score #zs room matches 9 positioned -45 201 32 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 9 positioned -34 201 6 run function rlk:room/prop/p_boulder
execute if score #zs room matches 9 positioned -38 201 11 run function rlk:room/prop/p_lantern
execute if score #zs room matches 9 positioned -28 201 21 run function rlk:room/prop/p_crates
execute if score #zs room matches 9 positioned -38 202 28 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 9 positioned -55 201 16 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 9 positioned -42 201 13 run function rlk:room/prop/p_boulder
execute if score #zs room matches 9 positioned -51 201 38 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 9 positioned -37 201 13 run function rlk:room/prop/p_boulder
execute if score #zs room matches 9 positioned -33 201 30 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 9 positioned -25 201 19 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 9 positioned -40 202 25 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 9 positioned -46 203 24 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -49 201 24 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -36 201 11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -58 201 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -26 202 17 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned -53 201 21 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned -32 201 32 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned -57 201 33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -52 204 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -33 201 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -58 201 25 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned -57 201 33 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned -45 202 24 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -50 201 36 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned -28 203 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -45 202 23 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned -29 201 32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -39 201 38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -26 201 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -56 201 37 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -28 201 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -33 202 8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -29 202 19 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -51 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -42 203 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -35 201 32 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned -51 204 28 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned -51 201 8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned -35 201 15 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned -33 201 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 run setblock -59 207 17 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -59 207 18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -59 207 21 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -58 207 17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -58 207 18 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -58 207 19 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -58 207 22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -57 208 26 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -56 208 26 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -56 208 27 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -51 207 15 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -51 209 22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -51 209 23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -50 207 14 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -34 209 24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -33 209 24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -27 207 24 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -27 207 25 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -26 207 24 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -26 207 25 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -22 208 20 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -22 208 21 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -22 208 22 minecraft:azalea_leaves[persistent=true] keep
return 10
