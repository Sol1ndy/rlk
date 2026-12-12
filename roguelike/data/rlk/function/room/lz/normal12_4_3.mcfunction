# 구역 건설 (normal12_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -42 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -42 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 19 -41 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 0 -41 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 0 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 4 run fill -40 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -44 200 -2 -43 200 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -48 200 3 -46 200 4 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -49 200 8 -45 200 10 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -44 200 0 -43 200 3 minecraft:gravel
execute if score #zs room matches 4 run fill -60 210 -4 -60 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 209 -15 -60 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 201 -4 -60 202 -3 minecraft:tuff
execute if score #zs room matches 4 run fill -60 208 -3 -60 208 -2 minecraft:andesite
execute if score #zs room matches 4 run fill -60 209 -18 -60 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 203 -15 -60 204 -15 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 209 -4 -41 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 210 -11 -41 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 209 -4 -41 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 201 -9 -41 202 -7 minecraft:andesite
execute if score #zs room matches 4 run fill -49 210 -20 -48 210 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -52 203 -20 -49 204 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -49 201 -20 -49 203 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -48 209 -20 -44 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -49 203 -20 -47 206 -20 minecraft:tuff
execute if score #zs room matches 4 run fill -60 201 16 -60 203 18 minecraft:andesite
execute if score #zs room matches 4 run fill -60 201 11 -60 203 15 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 203 8 -60 204 11 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 207 1 -60 207 4 minecraft:andesite
execute if score #zs room matches 4 run fill -60 206 15 -60 207 15 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 210 4 -60 210 4 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -59 209 19 -56 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -55 201 19 -53 202 19 minecraft:tuff
execute if score #zs room matches 4 run fill -50 203 19 -50 204 19 minecraft:granite
execute if score #zs room matches 4 run fill -56 201 19 -54 202 19 minecraft:andesite
execute if score #zs room matches 4 run fill -58 202 19 -55 202 19 minecraft:granite
execute if score #zs room matches 4 run fill -59 210 19 -59 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 201 3 -21 203 6 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 209 1 -21 210 2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 202 8 -21 203 12 minecraft:moss_block
execute if score #zs room matches 4 run fill -24 201 0 -23 202 0 minecraft:andesite
execute if score #zs room matches 4 run fill -39 205 0 -35 205 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -27 203 0 -22 205 0 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -34 204 0 -31 204 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -26 209 0 -24 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -33 206 0 -30 209 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -25 205 19 -22 206 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -25 206 19 -24 209 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -38 209 19 -38 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -35 201 19 -35 204 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -25 209 19 -22 210 19 minecraft:tuff
execute if score #zs room matches 4 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -19 -42 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -41 210 18 minecraft:air
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 4 run fill -59 201 -11 -49 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -1 -52 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 0 -52 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 1 -51 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 5 -53 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 6 -55 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 7 -22 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 8 -56 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 8 -22 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 9 -57 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 10 -55 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 10 -28 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 11 -57 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 11 -23 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 12 -55 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 13 -56 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 14 -57 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 0 -53 201 0 minecraft:dirt
execute if score #zs room matches 4 run fill -59 202 0 -53 202 0 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 1 -53 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -54 202 1 -53 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 5 -55 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 5 -55 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 6 -56 201 7 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 6 -56 202 7 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 12 -56 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 12 -56 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 13 -57 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 13 -57 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 14 -58 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 14 -58 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 16 -59 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 16 -59 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 1 -55 202 1 minecraft:dirt
execute if score #zs room matches 5 run fill -59 203 1 -55 203 1 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 2 -58 202 5 minecraft:dirt
execute if score #zs room matches 5 run fill -59 203 2 -58 203 5 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 2 -55 202 4 minecraft:dirt
execute if score #zs room matches 5 run fill -55 203 2 -55 203 4 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 4 -56 202 5 minecraft:dirt
execute if score #zs room matches 5 run fill -57 203 4 -56 203 5 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 11 -59 207 11 minecraft:andesite
execute if score #zs room matches 5 run fill -59 208 11 -59 208 11 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 2 -56 207 3 minecraft:stone
execute if score #zs room matches 5 run fill -57 208 2 -56 208 3 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 8 -28 207 9 minecraft:stone
execute if score #zs room matches 5 run fill -29 208 8 -28 208 9 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 9 -30 207 10 minecraft:stone
execute if score #zs room matches 5 run fill -30 208 9 -30 208 10 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 10 -29 207 10 minecraft:stone
execute if score #zs room matches 5 run fill -29 208 10 -29 208 10 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 12 -59 207 15 minecraft:stone
execute if score #zs room matches 5 run fill -59 208 12 -59 208 15 minecraft:podzol
execute if score #zs room matches 5 run fill -60 186 -18 -55 199 -13 minecraft:stone
execute if score #zs room matches 5 run fill -53 186 -18 -41 199 -13 minecraft:stone
execute if score #zs room matches 6 run fill -60 186 -8 -55 199 -3 minecraft:stone
execute if score #zs room matches 7 run fill -53 186 -8 -41 199 -3 minecraft:stone
execute if score #zs room matches 8 run fill -59 186 -17 -56 186 -14 minecraft:dirt
execute if score #zs room matches 8 run fill -59 187 -17 -56 188 -14 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -59 189 -17 -56 201 -14 minecraft:air
execute if score #zs room matches 8 run fill -52 186 -17 -42 186 -14 minecraft:dirt
execute if score #zs room matches 8 run fill -52 187 -17 -42 188 -14 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -52 189 -17 -42 201 -14 minecraft:air
execute if score #zs room matches 8 run fill -59 186 -7 -56 186 -4 minecraft:dirt
execute if score #zs room matches 8 run fill -59 187 -7 -56 188 -4 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -59 189 -7 -56 201 -4 minecraft:air
execute if score #zs room matches 9 run fill -52 186 -7 -42 186 -4 minecraft:dirt
execute if score #zs room matches 9 run fill -52 187 -7 -42 188 -4 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -52 189 -7 -42 201 -4 minecraft:air
execute if score #zs room matches 9 positioned -39 201 12 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 9 positioned -47 201 4 run function rlk:room/prop/p_boulder
execute if score #zs room matches 9 positioned -36 201 6 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 9 positioned -42 201 0 run function rlk:room/prop/p_hay
execute if score #zs room matches 9 positioned -27 201 13 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 9 positioned -48 201 -10 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 9 positioned -33 201 7 run function rlk:room/prop/p_boulder
execute if score #zs room matches 9 positioned -43 201 9 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 9 positioned -43 201 -3 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 9 positioned -57 203 7 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 9 positioned -42 201 -11 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 9 positioned -22 201 11 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 9 positioned -54 201 -9 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 9 positioned -32 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -58 204 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -51 201 9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -30 201 8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned -53 201 -6 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned -36 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -50 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -37 201 16 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -47 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -29 201 16 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -51 201 -16 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned -45 201 -19 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -43 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -58 203 7 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -51 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -38 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -29 201 18 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned -56 201 -18 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned -48 201 -4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -41 201 6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -58 201 -4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -33 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -27 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -28 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 run setblock -59 209 12 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -56 209 3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -30 209 9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -30 209 10 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -29 209 8 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -29 209 9 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -29 209 10 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -28 209 9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 positioned -40 201 4 run function rlk:room/prop/p_oak
return 10
