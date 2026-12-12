# 구역 건설 (levelup6_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -1 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -59 -1 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -59 -1 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -40 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -40 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -41 18 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 2 200 -48 5 200 -47 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 5 200 -51 9 200 -48 minecraft:moss_block
execute if score #zs room matches 4 run fill -4 200 -29 -2 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -16 200 -32 -13 200 -30 minecraft:moss_block
execute if score #zs room matches 4 run fill -15 200 -36 -11 200 -34 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -14 200 -35 -13 200 -33 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 204 -59 -20 207 -55 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 208 -45 -20 210 -41 minecraft:tuff
execute if score #zs room matches 4 run fill -20 210 -54 -20 210 -50 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 -49 -20 210 -45 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 208 -54 -20 210 -53 minecraft:andesite
execute if score #zs room matches 4 run fill -4 209 -60 -3 209 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -14 203 -60 -10 206 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -12 204 -60 -10 205 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -11 207 -60 -9 207 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -8 208 -60 -7 210 -60 minecraft:andesite
execute if score #zs room matches 4 run fill -20 203 -33 -20 204 -33 minecraft:andesite
execute if score #zs room matches 4 run fill -20 205 -37 -20 205 -35 minecraft:tuff
execute if score #zs room matches 4 run fill -20 208 -36 -20 209 -35 minecraft:andesite
execute if score #zs room matches 4 run fill -20 203 -40 -20 206 -36 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 210 -22 -20 210 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 210 -32 -1 210 -27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 210 -34 -1 210 -34 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 201 -27 -1 202 -26 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 210 -29 -1 210 -24 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -1 202 -33 -1 205 -30 minecraft:cobblestone
execute if score #zs room matches 4 run fill -18 206 -21 -16 207 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -18 210 -21 -15 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -14 210 -21 -13 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -5 207 -21 -5 208 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -15 205 -21 -13 205 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 19 206 -60 19 208 -56 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 209 -48 19 210 -47 minecraft:andesite
execute if score #zs room matches 4 run fill 19 208 -59 19 208 -56 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 205 -51 19 208 -51 minecraft:granite
execute if score #zs room matches 4 run fill 19 209 -48 19 210 -43 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 204 -53 19 206 -48 minecraft:tuff
execute if score #zs room matches 4 run fill 3 210 -60 7 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 12 203 -60 16 205 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill 14 202 -60 15 205 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 5 204 -60 8 204 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 12 210 -41 15 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 7 210 -41 10 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 12 204 -41 17 204 -41 minecraft:granite
execute if score #zs room matches 4 run fill 16 210 -41 18 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 7 210 -41 10 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 14 207 -41 14 210 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -60 -1 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -59 -1 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -40 -2 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 5 run fill -9 201 -59 -3 201 -59 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -59 8 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -58 -8 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -58 -3 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -57 -9 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -57 -2 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -55 -6 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 -54 -3 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -53 -15 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -52 -17 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -52 -15 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 -52 -5 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -45 -11 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -44 -11 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -43 -12 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -42 -18 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -37 -6 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -36 -10 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -36 -7 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -31 -8 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -27 -8 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -26 -10 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -26 -7 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -25 -7 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 -24 -6 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -58 -5 201 -56 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 -58 -5 202 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -57 -8 201 -56 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 -57 -8 202 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -57 -4 201 -55 minecraft:dirt
execute if score #zs room matches 5 run fill -4 202 -57 -4 202 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 -55 -5 201 -55 minecraft:dirt
execute if score #zs room matches 5 run fill -5 202 -55 -5 202 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -52 -16 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 -52 -16 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -51 -17 201 -51 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -51 -17 202 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -50 -18 201 -50 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -50 -18 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -49 -19 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -49 -19 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -45 -19 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -45 -19 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -45 -15 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -45 -15 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -44 -16 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 -44 -16 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -44 -12 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill -14 202 -44 -12 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -43 -18 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 -43 -18 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -36 -8 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 -36 -8 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -26 -9 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 -26 -9 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -25 -8 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 -25 -8 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -24 -7 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 -24 -7 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -50 -17 202 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -17 203 -50 -17 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -49 -18 202 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -18 203 -49 -18 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -48 -19 202 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -19 203 -48 -19 203 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -45 -16 202 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -16 203 -45 -16 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 1 186 -60 6 199 -53 minecraft:stone
execute if score #zs room matches 6 run fill 1 186 -51 6 199 -41 minecraft:stone
execute if score #zs room matches 6 run fill -16 186 -41 -12 199 -35 minecraft:stone
execute if score #zs room matches 7 run fill -16 186 -33 -12 199 -21 minecraft:stone
execute if score #zs room matches 8 run fill -20 186 -30 -15 199 -21 minecraft:stone
execute if score #zs room matches 8 run fill 2 186 -59 5 186 -54 minecraft:dirt
execute if score #zs room matches 8 run fill 2 187 -59 5 188 -54 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 2 189 -59 5 201 -54 minecraft:air
execute if score #zs room matches 9 run fill 2 186 -50 5 186 -42 minecraft:dirt
execute if score #zs room matches 9 run fill 2 187 -50 5 188 -42 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill 2 189 -50 5 201 -42 minecraft:air
execute if score #zs room matches 9 run fill -15 186 -40 -13 186 -36 minecraft:dirt
execute if score #zs room matches 9 run fill -15 187 -40 -13 188 -36 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -15 189 -40 -13 201 -36 minecraft:air
execute if score #zs room matches 9 run fill -15 186 -32 -13 186 -22 minecraft:dirt
execute if score #zs room matches 9 run fill -15 187 -32 -13 188 -22 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -15 189 -32 -13 201 -22 minecraft:air
execute if score #zs room matches 10 run fill -19 186 -29 -16 186 -22 minecraft:dirt
execute if score #zs room matches 10 run fill -19 187 -29 -16 188 -22 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill -19 189 -29 -16 201 -22 minecraft:air
execute if score #zs room matches 10 positioned 8 201 -48 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 10 positioned -4 202 -54 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 10 positioned -4 201 -24 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 10 positioned -16 201 -59 run function rlk:room/prop/p_boulder
execute if score #zs room matches 10 positioned -15 201 -55 run function rlk:room/prop/p_lantern
execute if score #zs room matches 10 positioned -2 201 -49 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 10 positioned -7 201 -42 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 10 positioned -13 201 -56 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 10 positioned -9 201 -40 run function rlk:room/prop/p_boulder
execute if score #zs room matches 10 positioned -1 201 -52 run function rlk:room/prop/p_boulder
execute if score #zs room matches 10 positioned 8 201 -55 run function rlk:room/prop/p_crates
execute if score #zs room matches 10 positioned -12 201 -31 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 10 positioned -1 201 -55 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 10 positioned 15 201 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -9 201 -42 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -18 201 -22 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned -3 202 -53 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned 4 201 -47 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned -12 201 -22 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 16 201 -55 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned -8 202 -26 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned -19 204 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -19 201 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 17 201 -49 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned -8 201 -30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -19 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -11 201 -41 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -12 201 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -9 203 -22 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -8 201 -38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -13 201 -35 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned 14 201 -53 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned -6 201 -47 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned -2 201 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -12 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 7 201 -50 run function rlk:room/prop/p_litter
execute if score #zs room matches 11 positioned 7 201 -52 run function rlk:room/prop/p_birch
return 11
