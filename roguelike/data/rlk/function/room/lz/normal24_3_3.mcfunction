# 구역 건설 (normal24_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -41 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -41 208 -42 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -41 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -39 201 -40 -22 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -39 209 -40 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -32 200 -56 -30 200 -53 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -34 200 -51 -32 200 -50 minecraft:moss_block
execute if score #zs room matches 4 run fill -35 200 -25 -33 200 -24 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -54 200 -51 -51 200 -49 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -32 200 -36 -30 200 -34 minecraft:moss_block
execute if score #zs room matches 4 run fill -27 200 -52 -23 200 -50 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 209 -46 -60 210 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -60 210 -51 -60 210 -48 minecraft:tuff
execute if score #zs room matches 4 run fill -60 205 -60 -60 206 -59 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 202 -43 -60 203 -41 minecraft:andesite
execute if score #zs room matches 4 run fill -60 209 -51 -60 210 -48 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 202 -53 -60 203 -52 minecraft:andesite
execute if score #zs room matches 4 run fill -58 209 -60 -54 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -59 203 -60 -55 206 -60 minecraft:andesite
execute if score #zs room matches 4 run fill -47 203 -60 -46 206 -60 minecraft:granite
execute if score #zs room matches 4 run fill -51 201 -60 -46 203 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -56 201 -60 -56 203 -60 minecraft:andesite
execute if score #zs room matches 4 run fill -45 208 -60 -42 208 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill -43 201 -41 -42 204 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -55 202 -41 -53 203 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -60 201 -41 -57 202 -41 minecraft:tuff
execute if score #zs room matches 4 run fill -47 204 -41 -43 206 -41 minecraft:andesite
execute if score #zs room matches 4 run fill -45 207 -41 -44 210 -41 minecraft:tuff
execute if score #zs room matches 4 run fill -59 202 -41 -56 205 -41 minecraft:andesite
execute if score #zs room matches 4 run fill -21 207 -48 -21 207 -48 minecraft:andesite
execute if score #zs room matches 4 run fill -21 209 -52 -21 210 -47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 205 -47 -21 207 -46 minecraft:tuff
execute if score #zs room matches 4 run fill -21 203 -55 -21 203 -55 minecraft:moss_block
execute if score #zs room matches 4 run fill -31 208 -60 -26 210 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -30 203 -60 -29 206 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -29 210 -60 -29 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -28 208 -60 -25 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -24 209 -60 -23 210 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 202 -34 -40 202 -29 minecraft:granite
execute if score #zs room matches 4 run fill -40 206 -36 -40 206 -31 minecraft:andesite
execute if score #zs room matches 4 run fill -40 210 -39 -40 210 -38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 210 -34 -40 210 -30 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 202 -37 -40 205 -34 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 207 -28 -40 208 -25 minecraft:tuff
execute if score #zs room matches 4 run fill -21 202 -30 -21 205 -26 minecraft:tuff
execute if score #zs room matches 4 run fill -21 201 -40 -21 201 -39 minecraft:tuff
execute if score #zs room matches 4 run fill -21 202 -25 -21 204 -23 minecraft:tuff
execute if score #zs room matches 4 run fill -21 210 -40 -21 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 202 -37 -21 204 -36 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -22 204 -21 -22 204 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -25 203 -21 -24 204 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -28 209 -21 -24 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -29 208 -21 -24 210 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -28 209 -21 -25 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -32 209 -21 -30 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -41 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -59 -41 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -22 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -50 201 -59 -50 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -57 -59 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -47 -35 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -46 -37 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -45 -38 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -45 -36 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -45 -28 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -44 -28 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -42 -27 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -41 -26 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -40 -25 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -39 -36 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -39 -30 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -38 -31 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -45 -35 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -45 -35 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -44 -36 201 -40 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 -44 -36 202 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -44 -30 201 -40 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -44 -30 202 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -39 -31 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -39 -31 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -54 -36 205 -53 minecraft:stone
execute if score #zs room matches 5 run fill -37 206 -54 -36 206 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -57 186 -60 -52 199 -50 minecraft:stone
execute if score #zs room matches 6 run fill -48 186 -60 -42 199 -56 minecraft:stone
execute if score #zs room matches 6 run fill -48 186 -54 -42 199 -48 minecraft:stone
execute if score #zs room matches 7 run fill -57 186 -48 -52 199 -41 minecraft:stone
execute if score #zs room matches 7 run fill -48 186 -46 -42 199 -41 minecraft:stone
execute if score #zs room matches 8 run fill -34 186 -36 -29 199 -30 minecraft:stone
execute if score #zs room matches 8 run fill -56 186 -59 -53 186 -51 minecraft:dirt
execute if score #zs room matches 8 run fill -56 187 -59 -53 188 -51 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -56 189 -59 -53 201 -51 minecraft:air
execute if score #zs room matches 9 run fill -47 186 -59 -43 186 -57 minecraft:dirt
execute if score #zs room matches 9 run fill -47 187 -59 -43 188 -57 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -47 189 -59 -43 201 -57 minecraft:air
execute if score #zs room matches 9 run fill -47 186 -53 -43 186 -49 minecraft:dirt
execute if score #zs room matches 9 run fill -47 187 -53 -43 188 -49 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -47 189 -53 -43 201 -49 minecraft:air
execute if score #zs room matches 9 run fill -56 186 -47 -53 186 -42 minecraft:dirt
execute if score #zs room matches 9 run fill -56 187 -47 -53 188 -42 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -56 189 -47 -53 201 -42 minecraft:air
execute if score #zs room matches 10 run fill -47 186 -45 -43 186 -42 minecraft:dirt
execute if score #zs room matches 10 run fill -47 187 -45 -43 188 -42 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill -47 189 -45 -43 201 -42 minecraft:air
execute if score #zs room matches 10 run fill -33 186 -35 -30 186 -31 minecraft:dirt
execute if score #zs room matches 10 run fill -33 187 -35 -30 188 -31 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill -33 189 -35 -30 201 -31 minecraft:air
execute if score #zs room matches 10 positioned -33 201 -57 run function rlk:room/prop/p_boulder
execute if score #zs room matches 10 positioned -26 201 -59 run function rlk:room/prop/p_boulder
execute if score #zs room matches 10 positioned -52 201 -45 run function rlk:room/prop/p_crates
execute if score #zs room matches 10 positioned -22 201 -46 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 10 positioned -42 201 -48 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 10 positioned -46 201 -54 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 10 positioned -40 201 -54 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 10 positioned -26 201 -30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -24 201 -22 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned -54 201 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -42 201 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -56 201 -56 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned -25 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -38 202 -41 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -28 202 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -36 202 -39 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -25 201 -34 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -26 202 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -38 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -30 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -54 201 -55 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -34 202 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -25 201 -26 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned -22 201 -41 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -25 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -23 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -58 201 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -54 201 -58 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -52 201 -46 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 run setblock -37 207 -53 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -36 207 -54 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -36 207 -53 minecraft:short_grass keep
execute if score #zs room matches 11 positioned -49 201 -47 run function rlk:room/prop/p_birch
execute if score #zs room matches 11 positioned -38 201 -49 run function rlk:room/prop/p_birch
return 11
