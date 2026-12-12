# 구역 건설 (levelup2_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -60 -21 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -59 -21 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -59 -21 209 -41 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -40 -22 208 -21 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -40 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -6 200 -56 -2 200 -54 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -27 200 -42 -26 200 -39 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -34 200 -12 -30 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -16 200 -52 -13 200 -49 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -27 200 -15 -25 200 -14 minecraft:moss_block
execute if score #zs room matches 5 run fill -26 200 -51 -23 200 -50 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -8 200 -49 -5 200 -46 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 209 -53 -40 210 -53 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 204 -55 -40 206 -54 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 205 -58 -40 206 -53 minecraft:andesite
execute if score #zs room matches 5 run fill -27 209 -60 -25 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -30 201 -60 -25 201 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -28 206 -60 -27 207 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -29 204 -60 -24 207 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -25 208 -60 -21 209 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 210 -33 -40 210 -28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 203 -27 -40 204 -26 minecraft:andesite
execute if score #zs room matches 5 run fill -21 209 -26 -21 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 201 -10 -40 201 -10 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -40 209 -8 -40 209 -8 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 203 -20 -40 205 -17 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 205 -1 -40 205 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -21 209 -3 -21 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 207 -20 -21 210 -15 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -21 206 -6 -21 208 -2 minecraft:andesite
execute if score #zs room matches 5 run fill -21 208 -3 -21 208 -3 minecraft:tuff
execute if score #zs room matches 5 run fill -21 210 -17 -21 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -22 201 -1 -21 201 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -35 205 -1 -32 205 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -34 209 -1 -32 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -29 205 -1 -26 206 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -33 209 -1 -33 210 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -1 201 -58 -1 201 -55 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 201 -44 -1 203 -41 minecraft:andesite
execute if score #zs room matches 5 run fill -1 204 -53 -1 207 -49 minecraft:andesite
execute if score #zs room matches 5 run fill -1 209 -50 -1 210 -49 minecraft:granite
execute if score #zs room matches 5 run fill -2 210 -60 -2 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -9 209 -60 -7 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -13 210 -60 -8 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -8 206 -41 -5 208 -41 minecraft:granite
execute if score #zs room matches 5 run fill -15 201 -41 -11 202 -41 minecraft:tuff
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -59 -21 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -22 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 5 run fill -18 201 -59 -18 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -59 -12 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -57 -13 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -54 -35 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -52 -35 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -52 -10 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -51 -11 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -51 -8 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -50 -9 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -46 -12 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -45 -33 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -45 -10 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -44 -33 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -44 -10 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -43 -34 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -42 -39 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -42 -35 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -41 -36 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -30 -33 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -29 -31 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -28 -34 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -28 -30 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -27 -31 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -26 -29 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -23 -35 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -23 -31 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -22 -36 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -22 -32 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -21 -33 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -20 -33 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -8 -37 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -59 -13 201 -58 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -59 -13 202 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -52 -36 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 -52 -36 202 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -50 -10 201 -46 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 -50 -10 202 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -46 -11 201 -46 minecraft:dirt
execute if score #zs room matches 6 run fill -11 202 -46 -11 202 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -45 -35 201 -43 minecraft:dirt
execute if score #zs room matches 6 run fill -35 202 -45 -35 202 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -44 -34 201 -44 minecraft:dirt
execute if score #zs room matches 6 run fill -34 202 -44 -34 202 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -42 -36 201 -42 minecraft:dirt
execute if score #zs room matches 6 run fill -38 202 -42 -36 202 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -28 -33 201 -25 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 -28 -33 202 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -27 -32 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 -27 -32 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -26 -31 201 -25 minecraft:dirt
execute if score #zs room matches 6 run fill -31 202 -26 -31 202 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -23 -33 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -34 202 -23 -33 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -22 -35 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -35 202 -22 -35 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -21 -38 205 -19 minecraft:andesite
execute if score #zs room matches 6 run fill -39 206 -21 -38 206 -19 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -6 -25 205 -6 minecraft:andesite
execute if score #zs room matches 6 run fill -27 206 -6 -25 206 -6 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -5 -26 205 -5 minecraft:andesite
execute if score #zs room matches 6 run fill -26 206 -5 -26 206 -5 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -57 -7 205 -56 minecraft:stone
execute if score #zs room matches 6 run fill -8 206 -57 -7 206 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 -56 -9 205 -55 minecraft:stone
execute if score #zs room matches 6 run fill -9 206 -56 -9 206 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -55 -8 205 -55 minecraft:stone
execute if score #zs room matches 6 run fill -8 206 -55 -8 206 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -7 -26 205 -7 minecraft:stone
execute if score #zs room matches 6 run fill -26 206 -7 -26 206 -7 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -24 -31 207 -24 minecraft:andesite
execute if score #zs room matches 6 run fill -33 208 -24 -31 208 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -23 -32 207 -23 minecraft:andesite
execute if score #zs room matches 6 run fill -32 208 -23 -32 208 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -25 -32 207 -25 minecraft:stone
execute if score #zs room matches 6 run fill -32 208 -25 -32 208 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -16 -35 207 -14 minecraft:stone
execute if score #zs room matches 6 run fill -35 208 -16 -35 208 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -15 -36 207 -15 minecraft:stone
execute if score #zs room matches 6 run fill -36 208 -15 -36 208 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -15 -34 207 -15 minecraft:stone
execute if score #zs room matches 6 run fill -34 208 -15 -34 208 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -21 186 -55 -13 199 -48 minecraft:stone
execute if score #zs room matches 7 run fill -35 186 -10 -31 199 -1 minecraft:stone
execute if score #zs room matches 7 run fill -20 186 -54 -14 186 -49 minecraft:dirt
execute if score #zs room matches 7 run fill -20 187 -54 -14 188 -49 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill -20 189 -54 -14 201 -49 minecraft:air
execute if score #zs room matches 8 run fill -34 186 -9 -32 186 -2 minecraft:dirt
execute if score #zs room matches 8 run fill -34 187 -9 -32 188 -2 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -34 189 -9 -32 201 -2 minecraft:air
execute if score #zs room matches 8 positioned -24 201 -24 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 8 positioned -21 201 -55 run function rlk:room/prop/p_crates
execute if score #zs room matches 8 positioned -11 202 -49 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned -5 201 -59 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 8 positioned -28 201 -40 run function rlk:room/prop/p_lantern
execute if score #zs room matches 8 positioned -31 201 -5 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 8 positioned -22 201 -57 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 8 positioned -4 201 -49 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 8 positioned -29 201 -19 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 8 positioned -34 201 -40 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 8 positioned -24 201 -16 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 8 positioned -23 201 -9 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 8 positioned -20 201 -51 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -4 201 -59 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -22 201 -49 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -39 203 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -14 201 -44 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -30 201 -13 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -27 201 -53 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -11 201 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -26 201 -59 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -28 201 -17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -29 201 -27 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -30 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -19 201 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -39 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -22 201 -29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -27 201 -40 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -31 201 -4 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -36 201 -27 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -31 201 -33 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -16 201 -53 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -24 201 -25 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -15 201 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -2 201 -45 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -37 202 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -27 201 -40 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -19 201 -55 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -31 201 -47 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -18 201 -52 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -30 201 -44 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -11 201 -42 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -22 201 -20 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -39 201 -55 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -21 201 -47 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -10 202 -52 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -28 201 -39 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -22 201 -25 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 run setblock -39 207 -20 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -39 207 -19 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -38 207 -21 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -38 207 -20 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -38 207 -19 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -36 209 -15 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -35 209 -16 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -35 209 -15 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -35 209 -14 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -33 209 -24 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -32 209 -24 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -31 209 -24 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -26 207 -7 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -26 207 -6 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -26 207 -5 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -25 207 -6 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -9 207 -56 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -8 207 -57 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -8 207 -55 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -7 207 -57 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -7 207 -56 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 positioned -31 201 -14 run function rlk:room/prop/p_birch
execute if score #zs room matches 9 positioned -31 201 -38 run function rlk:room/prop/p_oak_big
execute if score #zs room matches 9 positioned -23 201 -47 run function rlk:room/prop/p_oak
return 9
