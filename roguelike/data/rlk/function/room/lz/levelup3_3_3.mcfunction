# 구역 건설 (levelup3_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -60 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -42 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -42 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -42 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -21 -41 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -40 -41 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -40 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -40 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -30 200 -28 -29 200 -27 minecraft:moss_block
execute if score #zs room matches 4 run fill -31 200 -38 -27 200 -36 minecraft:gravel
execute if score #zs room matches 4 run fill -49 200 -57 -47 200 -56 minecraft:gravel
execute if score #zs room matches 4 run fill -49 200 -55 -48 200 -53 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -27 200 -27 -24 200 -25 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -47 200 -52 -44 200 -50 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -50 200 -56 -49 200 -53 minecraft:gravel
execute if score #zs room matches 4 run fill -28 200 -32 -26 200 -29 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -60 209 -57 -60 210 -52 minecraft:andesite
execute if score #zs room matches 4 run fill -60 209 -46 -60 210 -42 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 204 -60 -60 207 -57 minecraft:andesite
execute if score #zs room matches 4 run fill -60 201 -53 -60 201 -48 minecraft:andesite
execute if score #zs room matches 4 run fill -41 205 -44 -41 207 -41 minecraft:tuff
execute if score #zs room matches 4 run fill -41 209 -54 -41 210 -52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 202 -45 -41 204 -42 minecraft:cobblestone
execute if score #zs room matches 4 run fill -41 209 -54 -41 210 -49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 204 -48 -41 207 -47 minecraft:andesite
execute if score #zs room matches 4 run fill -41 203 -59 -41 204 -55 minecraft:tuff
execute if score #zs room matches 4 run fill -41 201 -60 -41 203 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -55 210 -60 -50 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -57 202 -60 -56 205 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -57 210 -60 -55 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -49 202 -60 -47 204 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 209 -34 -60 210 -29 minecraft:tuff
execute if score #zs room matches 4 run fill -60 205 -38 -60 208 -37 minecraft:andesite
execute if score #zs room matches 4 run fill -60 202 -40 -60 202 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -60 210 -30 -60 210 -29 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -60 203 -25 -60 205 -25 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -60 210 -35 -60 210 -32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -58 209 -21 -53 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -44 209 -21 -42 210 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -58 206 -21 -54 209 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -46 205 -21 -42 207 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 206 -26 -21 206 -23 minecraft:granite
execute if score #zs room matches 4 run fill -21 209 -30 -21 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 208 -33 -21 209 -30 minecraft:granite
execute if score #zs room matches 4 run fill -21 201 -25 -21 201 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -21 209 -28 -21 210 -28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 203 -27 -21 206 -25 minecraft:tuff
execute if score #zs room matches 4 run fill -31 207 -40 -29 210 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -36 202 -40 -34 204 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 210 -40 -36 210 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -36 207 -40 -35 207 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -35 205 -21 -35 206 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -31 201 -21 -29 201 -21 minecraft:granite
execute if score #zs room matches 4 run fill -39 210 -21 -37 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -27 206 -21 -26 208 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 -60 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -60 -42 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -59 -42 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -40 -41 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -59 201 -59 -59 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -59 -52 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -56 -58 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -56 -53 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -55 -54 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -54 -55 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -49 -57 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -48 -58 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -48 -54 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -47 -53 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -46 -52 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -44 -50 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -43 -49 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -42 -56 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -42 -50 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -42 -48 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -40 -47 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -38 -57 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -38 -49 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -37 -58 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -36 -56 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -36 -50 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -35 -51 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -35 -49 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -35 -38 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -34 -55 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -34 -43 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -34 -37 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -33 -42 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -33 -38 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -33 -36 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -32 -35 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -31 -44 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 -28 -43 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -28 -37 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -27 -42 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -27 -38 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -26 -44 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 -26 -39 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -59 -54 201 -57 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 -59 -54 202 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -56 -55 201 -56 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 -56 -55 202 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -43 -53 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -53 202 -43 -53 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -42 -54 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 -42 -54 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -42 -51 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 -42 -51 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -41 -56 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -56 202 -41 -56 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -41 -50 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 -41 -50 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -39 -57 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 -39 -57 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -39 -49 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 -39 -49 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 -33 -39 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill -41 202 -33 -39 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -32 -42 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 -32 -42 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -32 -38 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -32 -38 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 -31 -43 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 -31 -43 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -31 -37 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -31 -37 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -56 -59 206 -53 minecraft:andesite
execute if score #zs room matches 5 run fill -59 207 -56 -59 207 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -57 -59 206 -57 minecraft:stone
execute if score #zs room matches 5 run fill -59 207 -57 -59 207 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -52 -59 206 -52 minecraft:stone
execute if score #zs room matches 5 run fill -59 207 -52 -59 207 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -37 -49 207 -37 minecraft:andesite
execute if score #zs room matches 5 run fill -49 208 -37 -49 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -38 -47 207 -37 minecraft:stone
execute if score #zs room matches 5 run fill -48 208 -38 -47 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -36 -48 207 -36 minecraft:stone
execute if score #zs room matches 5 run fill -49 208 -36 -48 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -35 -35 207 -34 minecraft:stone
execute if score #zs room matches 5 run fill -36 208 -35 -35 208 -34 minecraft:podzol
execute if score #zs room matches 5 positioned -45 201 -57 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 5 positioned -47 201 -50 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 5 positioned -31 201 -29 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 5 positioned -55 202 -47 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 5 positioned -32 201 -39 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 5 positioned -51 203 -41 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 5 positioned -55 203 -42 run function rlk:room/prop/p_hay
execute if score #zs room matches 5 positioned -37 202 -28 run function rlk:room/prop/p_hay
execute if score #zs room matches 5 positioned -28 201 -28 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 5 positioned -46 201 -46 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 5 positioned -32 201 -26 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -59 201 -37 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -50 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -30 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -46 201 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -29 201 -25 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -48 201 -26 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -54 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -39 203 -29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -49 201 -33 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -54 201 -50 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -23 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -45 201 -46 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -43 202 -32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -50 201 -47 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -25 201 -33 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -26 201 -26 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -34 201 -30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -53 203 -39 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -24 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -37 203 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -56 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -43 201 -44 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 run setblock -59 208 -55 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -59 208 -54 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -59 208 -53 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -59 208 -52 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -49 209 -37 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -49 209 -36 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -48 209 -38 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -36 209 -34 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -35 209 -35 minecraft:short_grass keep
execute if score #zs room matches 6 positioned -46 201 -55 run function rlk:room/prop/p_oak_big
return 6
